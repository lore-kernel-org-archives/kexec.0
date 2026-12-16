Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7135F606A333
	for <kexec@archiver.kernel.org>; Wed, 16 Dec 2026 19:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gywb3JUm;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=TFNaX590
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HJG1w9FldETACNg+O5hWHM7SalHri1Qob/BdJfunr1M=; b=Gywb3JUmw7olWIUtqWb1lnZrlb
	8aeNG5p/gF9n3OlzobTGh9uFa0g0O9iBxWixcomu8e0GH8nr3luBpdmKdVyhNmt7q6cX0fqw+VmMW
	up8izFKaa7TqutY2SccEC3vdY5lXvZBgDUbzlN0YamJ1DtT2I5SpYSZ+x0Zf2b3SiLZG2J9LMvzNj
	Kx6u0106zXhCc2BrxRPfxYQeZSH/Cz/wf2dY4D7l+gAGFOK847Aga5gDtTFUekLsHtbsijQ6xnvGW
	lPIEbB9/6VTA4Qk05AlTJMfciRlxoSrHAFKRDqleytisRCAOpp8A3/RXPmMNp6xVRftb1JYEbL0x5
	RZYAfpTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdujf-0000000EuXj-0Hvy;
	Wed, 16 Dec 2026 19:32:23 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdujZ-0000000EuWn-00OJ
	for kexec@lists.infradead.org;
	Wed, 16 Dec 2026 19:32:19 +0000
Received: from UbuntuVM-22.efytirfs5hsengjwslc1ligxab.xx.internal.cloudapp.net (unknown [20.112.67.58])
	by linux.microsoft.com (Postfix) with ESMTPSA id 5071420B716D;
	Wed, 16 Dec 2026 11:32:13 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 5071420B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797449533;
	bh=HJG1w9FldETACNg+O5hWHM7SalHri1Qob/BdJfunr1M=;
	h=From:To:Cc:Subject:Date:From;
	b=TFNaX590bc02fF0+iCwthWpLQZDbdSutd1vxOyFaSyyxQE+xhx8aukoku7J1RYiSD
	 T36NLhPROh2ij3vIEiIjAj5TjeQtYcy75iNQ3PxlI6z2WK3fgFtUHsdAyL303OUW3w
	 MI/B8wWxqBk96KjDfycIXHn7RzWQQiVlmKbKt/7E=
From: Hardik Garg <hargar@linux.microsoft.com>
To: tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org
Cc: hpa@zytor.com,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	akpm@linux-foundation.org,
	vgoyal@redhat.com,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] x86/kexec: don't write before an omitted command line
Date: Wed, 16 Dec 2026 19:31:54 +0000
Message-Id: <20261216193154.43677-1-hargar@linux.microsoft.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_113217_074086_09D8C4D0 
X-CRM114-Status: GOOD (  13.51  )
X-Spam-Score: -4.4 (----)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>

kexec_file_load() accepts a zero cmdline_len, in which case the command
line buffer is NULL. setup_cmdline() still passes it to memcpy() and
then terminates the string at cmdline_ptr[cmdline_len - 1], which for a
normal kexec image is cmdline_ptr[-1]: the last byte of the boot_params
structure that precedes the command line in the same buffer.

That byte is padding and the buffer is zeroed, so the result is still an
empty command line, but the code writes outside the command line and
calls memcpy() with a NULL source.

When no command line is supplied or reused, the x86-64 bzImage loader
in kexec-tools passes a single NUL byte (cmdline_len == 1). By contrast,
u-root's kexec command passes a length of zero to kexec_file_load().

Only copy a command line that was supplied, and terminate the result
only when it is not empty. A crash kernel's command line still has the
trailing space of its prefix replaced by the terminator.

Fixes: 27f48d3e633b ("kexec-bzImage64: support for loading bzImage using 64bit entry")
Signed-off-by: Hardik Garg <hargar@linux.microsoft.com>
---
 arch/x86/kernel/kexec-bzimage64.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kernel/kexec-bzimage64.c b/arch/x86/kernel/kexec-bzimage64.c
index 3aa77006adab..af5d957cd4e9 100644
--- a/arch/x86/kernel/kexec-bzimage64.c
+++ b/arch/x86/kernel/kexec-bzimage64.c
@@ -86,10 +86,14 @@ static int setup_cmdline(struct kimage *image, struct boot_params *params,
 			len += sprintf(cmdline_ptr + len,
 					"dmcryptkeys=0x%lx ", image->dm_crypt_keys_addr);
 	}
-	memcpy(cmdline_ptr + len, cmdline, cmdline_len);
-	cmdline_len += len;
+	if (cmdline_len) {
+		memcpy(cmdline_ptr + len, cmdline, cmdline_len);
+		len += cmdline_len;
+	}
 
-	cmdline_ptr[cmdline_len - 1] = '\0';
+	/* Terminate the line, replacing the trailing space of a lone prefix. */
+	if (len)
+		cmdline_ptr[len - 1] = '\0';
 
 	kexec_dprintk("Final command line is: %s\n", cmdline_ptr);
 	cmdline_ptr_phys = bootparams_load_addr + cmdline_offset;

base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.34.1


