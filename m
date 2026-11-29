Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BCE606A327
	for <kexec@archiver.kernel.org>; Sun, 29 Nov 2026 10:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ywc0V6po;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=sM08Vbhy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Xif1E2tzjlyYaprEc3Nf1Dj7JjFAVYRymgjZ6E3/vZ0=; b=ywc0V6poByOmCAfBBT4mn8F1xt
	1mBPhF+ktQ/3WUFHXduXNIFR+2RAj5a2+zD1Zi73O0DPCNMUxcDJab5HKgDtF6+YIfSF7gQs7yuyX
	jl+uyk9O0RP/Yy+dc2UUjgZ2Y1XcxAxa0/r3cFEwGntADVJKB7dcAUEDRgTzPrccfSILGavtC/Lpy
	XsYMeePLz7Q0DnK7c9N/m7Nnqm5WMImexYfDodBtIJhLBwNAS5eL5isDRog1RjqcnESS4UOo3S7xn
	So57QQIzqGXHQaC2RJWAUWgeJB7mvyRuLetm1OPkgCJ40uxnqJY85cjjbQin0ohQfy7MQHTAYU5kA
	BY5NNF+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXc8q-00000001pUk-2Gx3;
	Sun, 29 Nov 2026 10:28:20 +0000
Received: from xmbghk7.mail.qq.com ([43.163.128.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXc8o-00000001pSr-1Ba0;
	Sun, 29 Nov 2026 10:28:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795948096; bh=Xif1E2tzjlyYaprEc3Nf1Dj7JjFAVYRymgjZ6E3/vZ0=;
	h=From:To:Cc:Subject:Date;
	b=sM08VbhyARhfJHb/Drl//VYVfF/le5AwwgO799rBXv4Qup0ufEnIxF+nvUtMwqYCK
	 jOA/wG+ap/iAE5ippwGNtOKJO5YyK0oK7SaFOafeYUREfZbagMZvhdq9Aq6xnznDp/
	 MEtjsA3ReoAvRSGUCCzZDhxwF9UkLFhdFOfSHb68=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 70904CAF; Sun, 29 Nov 2026 18:28:09 +0800
X-QQ-mid: xmsmtpt1795948089t2jjqacfy
Message-ID: <tencent_6C2575CF2AB88444E0E9D05E5A2C4FD9DC09@qq.com>
X-QQ-XMAILINFO: NDD+ZwUaH+mroTYk0AaQ8q69yA0RtUp7aoJZFIYEjYYwdUXcFX/wpcuVZcvg6Y
	 j7bBgBrhVdHHjFNuqKlP4Ebzs6XNIF0wOoLc/nHsLfC/As9pD31yBHfwX7QUInJzqYobtfiNVlir
	 uZ8cy/qG1FqbqsrQMi9kc8FnGtI8olIKImM3+SraYGgqw92uIwQOZBYlpOJ5MRgAAH9oJYdJlHp7
	 CMoSL3/0mqYCyANm4NY6yYdEy4HuFg9IzQ4mbpgGQ1fgSeMmqNxGRuSbaT2GQ1UZi3QZ0K3w8a/x
	 0+TA6NbXrSbTQefd0vTEScE4VD2zXVSf27snHcSCkY4stSm5Vqr3vsDdE7Uyc+E8phB0PTZZ0pf+
	 wlM1+X4z7BgTXqmxDmvtsLXTmkW9wh6N+GVaHVD2An4WhbXmyZreiKSiHVuMr7Rmco8YODFYrnMb
	 uH6I5CUgYmFcqs+ZnnPbc1rnA3hbX8fdUuQpCG7L1DwKG4IHGsu8xz8YGoRmD/TbVvKwD8+N2a6n
	 baTbc0DzCsIcpdi4GbU84Krbf/nbIigCsJb0APfb2Fqes24RxnyepTuP89y3bKvb5L6cI3PZzwqi
	 C1PibqCdz6cDEaOIjx3zAuf5FpjajiIhaDnx7QIYmOBegMcat47ZhbWy0WdCC7y9wCm2Hxn1MUda
	 Y4gy2qxGATqIYS0++G3qG8Rjd5E04M1e8d6RDw2SnYzA1cQQjG3gLu9weJyIsVtOx3PZj4O7Hu9d
	 IKjD24T89jwFhcfi1/GCtcI2lLLkj/iFgb9VTUGFYHqUmr3oMGo4mKMy1o6+FutEz0DOEOMn4n6K
	 +nzlh5hTp3fKoe9tiuXUeVTn09chXYZOUTbOoLk48GKDMm5wDBC36ru2VoludBIbo3Nwe92H7+k/
	 fONXfPzA3CgtK55jb3i9jCXJhL2yxSKjkdH8b1Z3bCH1Hq/Flwk1i5Lly4fLqoj98VHJQyyAjGsr
	 gk1VZHVrXVAkB6oCxdJyybhCE2fkS1ARrNHi2+kUezpqV6fKahhR4pKioXN57jawOa/Sltat8f6S
	 s0v6zT1U5VaS9qZb1AD5ExOw6b0LSHehWuv1tKuYC1OYMHJRha0UqpgDuxJaxVvXWHi15WPN48jg
	 719jcMg5LyKjIZ9mJpfr1qA8pQAw0UQFzZp/hdCMsgtvXJYrY=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Jingyi Sun <1045704958@qq.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Shradha Gupta <shradhagupta@linux.microsoft.com>,
	Thomas Huth <thuth@redhat.com>,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Pingfan Liu <piliu@redhat.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	Anton Blanchard <anton@samba.org>,
	Russell King <linux@armlinux.org.uk>,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2] kexec: use phys_addr_t in generic crash_free_reserved_phys_range()
Date: Sun, 29 Nov 2026 18:28:09 +0800
X-OQ-MSGID: <20261129102809.1022-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_022818_659774_CA818634 
X-CRM114-Status: GOOD (  10.42  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The generic crash_free_reserved_phys_range() in <linux/kexec.h> takes
the range as unsigned long, but its only caller, __crash_shrink_memory(),
passes resource_size_t values from crashk_res / crashk_low_res.

arm64, powerpc and s390 provide their own crash_free_reserved_phys_range();
all other architectures use the generic one. On 32-bit architectures
with a 64-bit phys_addr_t among them (e.g. ARM with LPAE), a crash kernel
region above 4GiB is then truncated to its low 32 bits when
/sys/kernel/kexec_crash_size is shrunk: free_reserved_page() is called
on unrelated low-memory pages, while the pages that were actually
released from the reservation stay reserved forever.

This was observed on QEMU (virt, cortex-a15, ARM_LPAE, 6G) with
"mem=1G@0x40000000 mem=512M@0x140000000 crashkernel=64M@0x150000000":
after "echo 0 > /sys/kernel/kexec_crash_size" the HighMem zone's
managed page count stayed unchanged, while the low-memory zone grew by
16384 pages (64MiB), i.e. the pages at 0x50000000-0x53ffffff were
"freed" instead of 0x150000000-0x153ffffff.

Use phys_addr_t for the range and the loop variable, and PHYS_PFN() to
derive the PFN.

Fixes: c0bb9e45f3a7 ("kdump: Allow shrinking of kdump region to be overridden")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
Changes in v2:
- Say which architectures provide their own helper (Mike Rapoport)
- Drop the unrelated x86_64 remark (Mike Rapoport)
- No code changes

v1: https://lore.kernel.org/all/tencent_0EE98A1C2110785434DE9692533FF737DD07@qq.com/

 include/linux/kexec.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/linux/kexec.h b/include/linux/kexec.h
index bac11e940e74..e21dcc316bf9 100644
--- a/include/linux/kexec.h
+++ b/include/linux/kexec.h
@@ -484,12 +484,12 @@ static inline phys_addr_t boot_phys_to_phys(unsigned long boot_phys)
 #endif
 
 #ifndef crash_free_reserved_phys_range
-static inline void crash_free_reserved_phys_range(unsigned long begin, unsigned long end)
+static inline void crash_free_reserved_phys_range(phys_addr_t begin, phys_addr_t end)
 {
-	unsigned long addr;
+	phys_addr_t addr;
 
 	for (addr = begin; addr < end; addr += PAGE_SIZE)
-		free_reserved_page(boot_pfn_to_page(addr >> PAGE_SHIFT));
+		free_reserved_page(boot_pfn_to_page(PHYS_PFN(addr)));
 }
 #endif
 

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0


