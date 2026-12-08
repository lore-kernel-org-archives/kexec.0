Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006B460A2615
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 02:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g2utlON8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZbKO9ZMW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rsgagqZ48Fp56btvuhIXw4Jxwlw6ssXYkTMNzBv7coA=; b=g2utlON8fiGEhp
	fOV1sHjUHjaKqTXABDla3YUS1KpC2z5eC1al/tQObSlH/aAUXHsZtbDMR65NSPHYbAHuJ/gWIW1Qr
	eIeuTeoR/YfpP3ITRodhTI6a/AJODHnCw0FhSeRJC1sras5TanhcYdXRc01F13pnmor6cco9aL13u
	W65eXqtEMNcakPzv0Kw/o8NLSVcKCvcuo7fGEhcUOVvspekAI5TQy60TUxYr809JGBSHrpsQb1654
	nWZDHSTf+q3/Fd0G1bC1MVZT+2L20OLGEaMIXABLz2SPNSGDLgfYpMI93eVnKSq8XlBKopSehhbPL
	S55OwtuKaoqpuE4ZUIJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalHY-000000081CE-0VsZ;
	Tue, 08 Dec 2026 02:50:21 +0000
Received: from mail-pj2-x06.google.com ([2607:f8b0:4864:39::6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalHV-0000000819J-1uH4
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 02:50:19 +0000
Received: by mail-pj2-x06.google.com with SMTP id 98e67ed59e1d1-3b4be95e0afso1910261a91.1
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 18:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698216; x=1797303016; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rsgagqZ48Fp56btvuhIXw4Jxwlw6ssXYkTMNzBv7coA=;
        b=ZbKO9ZMWzbWKlqe4u0ecx2unsatlfsTdyjEK7e32q73i3xb0JG6UigMEEkRPViR6We
         sQsL7eBcFgEKgZJawMbw8Urao0hZoBOBsKZbHaDBbl+mJKRzjKnIcTmHfvRWHarVxCzv
         KBgZfUIb/MDHkRZtSu2xxlBDF++tW7DmjF8PhMuLsHmmfQL5iXH39uIuY+hUmGDgPFHo
         Azhp/a3Gd0ZNbuFktpmFqGeUc1AgqkL9cur0cVGQzHBtvjy8DDvyCMVQDlGYmSlHfhTY
         q2pEUsjbrU3LvRIbWR7BD42QRZn/QsNQ68X9VnIKPlxUc1s2h/Q1Rr8ju257geTUjPMM
         azww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698216; x=1797303016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rsgagqZ48Fp56btvuhIXw4Jxwlw6ssXYkTMNzBv7coA=;
        b=o7M5WPvHqd7FKPLrsCIor3F5CBcu3AiYaA9y2MnCUlPmXCYWc0F5iL+0iLQ/aSclnw
         p+WhVONq9Of8VK1j+6yEHnhD+pOYSIp4WSziMtyr9t9baixRhEepnaOBFRsCR0dP4rfK
         +Gok7Y0d3JTzRCVorxDKyRs6zUhkNzx4oLqwmwmUpndh6936LyCt8sjVyi4nN/HHo25G
         zQtg8Ro1QfhcUUoVgH+v3HGPdf+jiQIhWl2YBKzdrEps3aj9jT4rSDL5NAAJglKIfMX6
         AKn99AJUS0COj40Z3kXKMGv7e5uf2Ii2eDCJgJ6OZSRYCA3KpgI5g4VbWQfGQ5+oRWZV
         SITA==
X-Forwarded-Encrypted: i=1; AL+hErEIfxTKkHwZ3NSxUeQNNzvLCLzun8Mloo+Cch/d2/tSyy/gBln6TQ4cUGGB/0ZztD65mdb/SQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGH10qvwC7cQf0RW+slNRLQyrs1jz2cu7eBixYuU9bfbgNeNF5Z
	w1+IsAYiuoA3TfEiHHJZP/x0AfMW3WxFph1kHbWo5mnTAnMiylAmEsdG
X-Gm-Gg: AZFdTZeDkqa/Stp0MMBbWowgkAK8LEnrpM0AKOoY+SBM41xbkcIEWc52maGCeoiVwV1
	0JAlaoXMQlmF2AHdeQAUXzStLtb0VgbJgTuC54mK6HTIsuu6lwphaONE+p/AkD7W96Cdet7gkVl
	QiCPA2XAMgAgZx4OIU9bw4AmMW9brcFAkWJcElKFQ6wdpW1owlxdjYcpG9iJsgl3trrWzLXt0pP
	oB37bul1+eveHp4u0ZdhKgNGC4W7qiTRNx6vLF5FxvaY+WFm3y1pn8WZSzEzcou9Ld230YPTf0g
	evYrXaTv+hFugIRQn50L86kljzoUIeC0o8UyE0Y7sfEzI0PhZ2eQ9WH55QR8N0WL9KZxXhr5Cxy
	Eadqg1FvLyzONEZmqr03h1HqMJEEmgqaipfiQvhjixBDXaREIDnI/7nYjClX9XG3+jLJI0pGd+Z
	TgapynX3IzMjoOzh4MentdspcP+CmbKMGtETEsECeT0a5njMVUcm1v2YZdN2r0TE/vph8fwg4Vh
	pQQZ8QWgxt37GeWiNo/zs21mPN0oU879sddcb+cojFgLpfypTSqjCPAhP5EEneZv3Xfc4UiPLiu
	Z25/tA2b/FxYl/Mqi3D1d70Q1xXlttmON7t+qGh9k/A=
X-Received: by 2002:a17:90b:1a84:b0:3aa:6b5d:a00a with SMTP id 98e67ed59e1d1-3b5e069989bmr12086305a91.53.1796698216372;
        Mon, 07 Dec 2026 18:50:16 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:15 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 2/8] crash_core: fold duplicated memblock arch hooks into the weak default
Date: Tue,  8 Dec 2026 10:49:26 +0800
Message-ID: <20261208024932.2843062-3-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_185017_784217_F551B697 
X-CRM114-Status: GOOD (  16.14  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

arm64, loongarch and riscv open-code the same memblock walk in
arch_get_system_nr_ranges() and arch_crash_populate_cmem(). Move it into
the __weak defaults in kernel/crash_core.c and delete the arch copies.

x86 is not affected as it overrides both hooks with its own
resource-tree based implementation. nr_ranges is unchanged on loongarch
too: its copy started from 2 without crashk_cma_cnt, and crashk_cma_cnt
is always 0 there since loongarch has no crashkernel CMA reservation.

No functional change.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/arm64/kernel/machine_kexec_file.c     | 29 ----------------------
 arch/loongarch/kernel/machine_kexec_file.c | 27 --------------------
 arch/riscv/kernel/machine_kexec_file.c     | 26 -------------------
 kernel/crash_core.c                        | 27 ++++++++++++++++++++
 4 files changed, 27 insertions(+), 82 deletions(-)

diff --git a/arch/arm64/kernel/machine_kexec_file.c b/arch/arm64/kernel/machine_kexec_file.c
index 14f453dd0946..18695f01043c 100644
--- a/arch/arm64/kernel/machine_kexec_file.c
+++ b/arch/arm64/kernel/machine_kexec_file.c
@@ -14,7 +14,6 @@
 #include <linux/kernel.h>
 #include <linux/kexec.h>
 #include <linux/libfdt.h>
-#include <linux/memblock.h>
 #include <linux/of.h>
 #include <linux/of_fdt.h>
 #include <linux/slab.h>
@@ -39,34 +38,6 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image)
 	return kexec_image_post_load_cleanup_default(image);
 }
 
-#ifdef CONFIG_CRASH_DUMP
-unsigned int arch_get_system_nr_ranges(void)
-{
-	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* for exclusion of crashkernel region */
-	phys_addr_t start, end;
-	u64 i;
-
-	for_each_mem_range(i, &start, &end)
-		nr_ranges++;
-
-	return nr_ranges;
-}
-
-int arch_crash_populate_cmem(struct crash_mem *cmem)
-{
-	phys_addr_t start, end;
-	u64 i;
-
-	for_each_mem_range(i, &start, &end) {
-		cmem->ranges[cmem->nr_ranges].start = start;
-		cmem->ranges[cmem->nr_ranges].end = end - 1;
-		cmem->nr_ranges++;
-	}
-
-	return 0;
-}
-#endif
-
 /*
  * Tries to add the initrd and DTB to the image. If it is not possible to find
  * valid locations, this function will undo changes to the image and return non
diff --git a/arch/loongarch/kernel/machine_kexec_file.c b/arch/loongarch/kernel/machine_kexec_file.c
index 0fe60907b97f..bef459287683 100644
--- a/arch/loongarch/kernel/machine_kexec_file.c
+++ b/arch/loongarch/kernel/machine_kexec_file.c
@@ -13,7 +13,6 @@
 #include <linux/ioport.h>
 #include <linux/kernel.h>
 #include <linux/kexec.h>
-#include <linux/memblock.h>
 #include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/types.h>
@@ -56,32 +55,6 @@ static void cmdline_add_initrd(struct kimage *image, unsigned long *cmdline_tmpl
 }
 
 #ifdef CONFIG_CRASH_DUMP
-unsigned int arch_get_system_nr_ranges(void)
-{
-	int nr_ranges = 2; /* for exclusion of crashkernel region */
-	phys_addr_t start, end;
-	uint64_t i;
-
-	for_each_mem_range(i, &start, &end)
-		nr_ranges++;
-
-	return nr_ranges;
-}
-
-int arch_crash_populate_cmem(struct crash_mem *cmem)
-{
-	phys_addr_t start, end;
-	uint64_t i;
-
-	for_each_mem_range(i, &start, &end) {
-		cmem->ranges[cmem->nr_ranges].start = start;
-		cmem->ranges[cmem->nr_ranges].end = end - 1;
-		cmem->nr_ranges++;
-	}
-
-	return 0;
-}
-
 /*
  * Add the "mem=size@start" command line parameter to command line, indicating the
  * memory region the new kernel can use to boot into.
diff --git a/arch/riscv/kernel/machine_kexec_file.c b/arch/riscv/kernel/machine_kexec_file.c
index dad7f02365d3..fdc6695e8588 100644
--- a/arch/riscv/kernel/machine_kexec_file.c
+++ b/arch/riscv/kernel/machine_kexec_file.c
@@ -37,32 +37,6 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image)
 }
 
 #ifdef CONFIG_CRASH_DUMP
-unsigned int arch_get_system_nr_ranges(void)
-{
-	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* For exclusion of crashkernel region */
-	phys_addr_t start, end;
-	u64 i;
-
-	for_each_mem_range(i, &start, &end)
-		nr_ranges++;
-
-	return nr_ranges;
-}
-
-int arch_crash_populate_cmem(struct crash_mem *cmem)
-{
-	phys_addr_t start, end;
-	u64 i;
-
-	for_each_mem_range(i, &start, &end) {
-		cmem->ranges[cmem->nr_ranges].start = start;
-		cmem->ranges[cmem->nr_ranges].end = end - 1;
-		cmem->nr_ranges++;
-	}
-
-	return 0;
-}
-
 static char *setup_kdump_cmdline(struct kimage *image, char *cmdline,
 				 unsigned long cmdline_len)
 {
diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index d0bd2d0cf899..faa0f22dbb41 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -281,8 +281,35 @@ static struct crash_mem *alloc_cmem(unsigned int nr_ranges)
 	return cmem;
 }
 
+#ifdef CONFIG_ARCH_KEEP_MEMBLOCK
+unsigned int __weak arch_get_system_nr_ranges(void)
+{
+	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* crashk_res + crashk_low_res, +CMA splits */
+	phys_addr_t start, end;
+	u64 i;
+
+	for_each_mem_range(i, &start, &end)
+		nr_ranges++;
+	return nr_ranges;
+}
+
+int __weak arch_crash_populate_cmem(struct crash_mem *cmem)
+{
+	phys_addr_t start, end;
+	u64 i;
+
+	for_each_mem_range(i, &start, &end) {
+		cmem->ranges[cmem->nr_ranges].start = start;
+		cmem->ranges[cmem->nr_ranges].end = end - 1;
+		cmem->nr_ranges++;
+	}
+	return 0;
+}
+#else
 unsigned int __weak arch_get_system_nr_ranges(void) { return 0; }
 int __weak arch_crash_populate_cmem(struct crash_mem *cmem) { return -1; }
+#endif
+
 int __weak arch_crash_exclude_ranges(struct crash_mem *cmem) { return 0; }
 
 int __weak arch_crash_exclude_mem_range(struct crash_mem **mem,
-- 
2.43.0


