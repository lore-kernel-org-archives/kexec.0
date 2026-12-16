Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215BF606A6AD
	for <kexec@archiver.kernel.org>; Wed, 16 Dec 2026 10:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sbeUgHFJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJJUqxsd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iby5U5041y+B0OrNjjXD6YkFO59823EU6M7yT9XQPsk=; b=sbeUgHFJS5qThlHy9/1BC2xOik
	VaoCF++KUXhHUFW1+D0r2JTY3cgOCSjVuzfxhStYv3QX8q8zUhNZ1WdwTiD3fBRYXB0+qrJPy/VTq
	JM7ZbLM+0ihFjrqf7nYbZn+OZ61s9elE9KjUB68NIHNy2+8m3bXXySuSjFrXjnqlviIYy8vlmFsdZ
	JDSq1nP2v3mPOxsuyQYFA3s7FHUlb0zD6nL7BeKVmKM+IN/lB4DT4xpPYkl8krMAPrLOWIge6w/Cy
	/8EF+FBjMQNnl0YMUlX8bDC/uOesCXcZl2prjbzEqAEAmCgNCZ4CuT2qAx7+LZbqGDiwoHNWQ8mzu
	v7IBuCdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdm9N-0000000DMMs-3sBV;
	Wed, 16 Dec 2026 10:22:21 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdm9K-0000000DMM7-3oXs
	for kexec@lists.infradead.org;
	Wed, 16 Dec 2026 10:22:21 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-387609bc451so1981876eec.1
        for <kexec@lists.infradead.org>; Wed, 16 Dec 2026 02:22:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797416538; x=1798021338; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iby5U5041y+B0OrNjjXD6YkFO59823EU6M7yT9XQPsk=;
        b=CJJUqxsd6/m3cvH4rfDfo95fZbnXTPuX4C9eWSGIjemvcAdNLMF/7ibzHV/p8vEBR5
         Wb8E903Ry6LnSXvA5+mNsr9cQHKayIXgRxUqlzUFGlBBUVlIglmlRDCrJOuL40fsHr7G
         oVlyS4ZqAC71ryojjeAcSDFKkDkkMx0OOeWthOrC36zOKrm+SsExGYJ1RoBlOCk0AbS8
         +UttP8cDTY0AmqYnpgw5y0aVrfcBOU4uu+i0ixLGV/rJ0iig5vodBaPx06mzYxLJMBDi
         8GIwpr027H8z/l3ozRCpYUZ/ENTLl4XcOFaCL6PHAnozC0hXWqa8PDrq4fPjz44x/RBu
         tK/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416538; x=1798021338;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iby5U5041y+B0OrNjjXD6YkFO59823EU6M7yT9XQPsk=;
        b=0+nHdGti6uhCL6Dyh2YX8gJicZUBcdUdG6g/zMxNUBfkpwEUXwT+hzwzaFaNPOB+5/
         pUORMegtlxgXjZbTXIYny8MpOxE4+96VXs03Luj/E2eaTM6d+/ydBu6kLwqm+jsZULRq
         cSd7dLleiIXSfM3sA7lGTuU4BTayBVe4oULQREBkun08qtWKhEZIupBrSKs4aK3Us3XT
         QvwZ5RmDgUgTaez74HFhbL/xXy7x9AZe4mAHoQ9JVV2PSs7+lhKKjORaQcFOQS3bBKUs
         OL90Iroy8rOTM76VJcsVGENJFeQrvHKudoxOD+PZMlCqyZsDH9vkvpngyliQKgurESCb
         Rj3A==
X-Forwarded-Encrypted: i=1; AL+hErERrBnqxe1gbARVoyyYLeALzaw59F8MRLjSJETjsalr6l0NZXGORWzFUBN23fxfRa0zWNbcrg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEL1u8EXSWYUDVX/sT8xy3S+YqlVEK6bw5VbqKQ9ckvWOnlavFb
	Y2lIbi21I83vBhP+tYhCU18LmxGYGFqwmGEBACrH6e83XiGJESuX+6xI6/NsPRdEZO6eWg==
X-Gm-Gg: AZFdTZeUXjjm9mW9tN9ufqEJ8mfD35MXN13cqVvBLRYfV4jMh/8hkayHoRcoZcn0RoB
	sQyjR8gr50aTETcPZDl45yLJzylnYiVdYR8mAMoJ3zZ1JpnshpuqQ6y/8fGlLoZRlDUR1nnT3tG
	XP76u4gkeEMTwBVKFbCr2V9C/XgYAFLLftEZ0JfS16nd1i1C1figqmyd/d+dZ32c9GuRkdz7V86
	4P1LDyg+9gdQEehdECo2VvHGD/cdnmIoq6A88tQy9CtAZyNrynbTquUB6mXSVAESEvl7oQkPg9E
	edXH3O7TZMel02XtyUYqZ6OMLNMPwDWNdxgKtfx/PBDOcOwQMx0xDgxPAyptK2LXHsfNmaOPXKD
	AVMHJ2EceXwLRp1/q453hfiIuSiCEOy/HLHfs4/6+OcPhoi/iyweIwAEo6mwr9PfOtJ66dPxdU7
	5vQ/FobLTKMab5CLrE0rGsIU0KiaCpuPaDa/WHSnhgTUVeBm/f36u/7HsfTfLSPft4Nrob3EKf6
	AXbH+RQ/X3mjBAhJyADlibFUVPXQXMvziPij6wHDWJOCHfQL0H1PbFk+GXAMkuzlmu+BmJeB0Nm
	V84S+g4gqzILKZKumao/XNFPsaaymLVxEa3XNS8g14+pJ3Vh2XeT53xRi309GQeTbjSCQdKsG7x
	fQ3IAH5IJRsHyFFRN2/92VyCYTuSJUaq+68OBu8Rc2zsj638FHOjkQvnfLa4LYy7WXKr/ze1zsn
	M+BEHnbw6Qxqf/CjNc7Ss=
X-Received: by 2002:a05:7300:c011:10b0:386:ea18:7868 with SMTP id 5a478bee46e88-38a5745e9a5mr1863043eec.2.1797416537551;
        Wed, 16 Dec 2026 02:22:17 -0800 (PST)
Received: from Developer ([102.70.116.82])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm10212603c88.11.2026.12.16.02.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:22:17 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
	Chen Pei <cp0613@linux.alibaba.com>,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] kho: restore the linux,kho-scratch device tree property name
Date: Wed, 16 Dec 2026 12:21:59 +0200
Message-ID: <20261216102159.1434-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_022219_094031_2DFFE24D 
X-CRM114-Status: GOOD (  19.20  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") also
renamed the /chosen property that carries the KHO boot memory range,
from "linux,kho-scratch" to "linux,kho-bootmem". The writer
(drivers/of/kexec.c) and the reader (drivers/of/fdt.c) were changed
together, so a kernel only finds the range when the previous kernel
uses the same name.

The property is part of the handover between two different kernels.
A v7.3 kernel writes "linux,kho-scratch". v7.4-rc7 looks only for
"linux,kho-bootmem", does not find it, and early_init_dt_check_kho()
returns without calling kho_populate(). The new kernel then boots as
if from a cold boot, and the preserved state is lost without a
message. A kexec from v7.4-rc7 back to v7.3 fails in the same way.
The KHO and LUO compatible strings are equal in both kernels, so
nothing refuses the pair. x86 is not affected, since it passes the
range in setup_data.

The /chosen binding in dt-schema documents "linux,kho-scratch", and
no released kernel writes "linux,kho-bootmem". Restore the old name in
both places, with a comment so that the name is not changed again. The
rest of the rename stays.

Tested on QEMU arm64 (virt) with the liveupdate selftest
luo_kexec_simple: with this patch the preserved session is retrieved
after a kexec from v7.3.8 into v7.4-rc7 and back; without it, neither
direction retrieves it.

The fault was found with a cross-version live update test harness
written for an ongoing study. The harness, this patch and its
changelog were prepared with an AI coding assistant (Claude Code,
Anthropic) and reviewed by the submitter.

Fixes: 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem")

Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>

---
Found by a cross-version live update test (v7.3.8 and v7.4-rc6/rc7 on
QEMU arm64, liveupdate selftest luo_kexec_simple): no KHO or LUO line
in the receiving kernel and the preserved session missing, while
same-version runs and x86_64 across the same versions pass.

The sashiko review of v2 3/4 flagged a mismatch between the writer
and the reader of this property inside one kernel. 8ebd2eb87f50
renames both, which moves the mismatch to the handover between a
v7.3 and a v7.4 kernel.

The riscv KHO series in review uses the same code in drivers/of, so
this patch covers it as well:
https://lore.kernel.org/all/20261106071459.2003-1-cp0613@linux.alibaba.com

Not done: real arm64 hardware, and kernels other than v7.3.8 and
v7.4-rc7.

The same series renamed kho_scratch= to kho_bootmem= with no alias,
as the sashiko review of v2 4/4 noted, so an old kho_scratch=
setting is now passed to init. Happy to send an alias if wanted.

#regzbot introduced: 8ebd2eb87f50

 drivers/of/fdt.c   | 3 ++-
 drivers/of/kexec.c | 5 +++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/of/fdt.c b/drivers/of/fdt.c
index ecc923102..46d9375d5 100644
--- a/drivers/of/fdt.c
+++ b/drivers/of/fdt.c
@@ -938,7 +938,8 @@ static void __init early_init_dt_check_kho(void)
 				      &fdt_start, &fdt_size))
 		return;
 
-	if (!of_flat_dt_get_addr_size(node, "linux,kho-bootmem",
+	/* Set by the previous kernel, which may be older: keep the name. */
+	if (!of_flat_dt_get_addr_size(node, "linux,kho-scratch",
 				      &bootmem_start, &bootmem_size))
 		return;
 
diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
index bb4e0d9bf..2f5b904aa 100644
--- a/drivers/of/kexec.c
+++ b/drivers/of/kexec.c
@@ -267,7 +267,8 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
 	ret = fdt_delprop(fdt, chosen_node, "linux,kho-fdt");
 	if (ret && ret != -FDT_ERR_NOTFOUND)
 		return ret;
-	ret = fdt_delprop(fdt, chosen_node, "linux,kho-bootmem");
+	/* Read by the next kernel, which may be older: keep the name. */
+	ret = fdt_delprop(fdt, chosen_node, "linux,kho-scratch");
 	if (ret && ret != -FDT_ERR_NOTFOUND)
 		return ret;
 
@@ -285,7 +286,7 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
 				       fdt_mem, fdt_len);
 	if (ret)
 		return ret;
-	ret = fdt_appendprop_addrrange(fdt, 0, chosen_node, "linux,kho-bootmem",
+	ret = fdt_appendprop_addrrange(fdt, 0, chosen_node, "linux,kho-scratch",
 				       bootmem_arr, bootmem_len);
 
 #endif /* CONFIG_KEXEC_HANDOVER */

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.43.0



