Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A83606A32F
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 02:50:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T27xhpqg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tgiEn2TT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q1CD6Jcm01uLI/XsGbEHjkJgZoQpD7yQ/2IjdjsW4/U=; b=T27xhpqg6KkR8Q
	ksR1Xf1f5nahWHHO5gCSjhHFA5Hw1+XQ/uuLtJHsJWeWXQ2FG4DegKZUdCyMXLer/CkQc6M/0IibV
	3PaTOYHG0XzjLiWClmeD7GyH2fkIKEqSpiIwUOwdxv6bqtagg+ha929CebidHpSAupMXd+/90ekcy
	X7i5kxPUcIAKUm8zboCQ8zSycKBXmUKGMZCN6ps/MIf3xN8dpo3m4er2izeLeOQbJusaB4gCoBUxl
	dIeld/azKXaX7pczNsT8VuNh1D7Gp4dHIq0tyZtkTv5gqtjagbwA4Hmt+arOM2bL2vMvOoRToPu0L
	nlQxXoP7mkN/P/zeMfIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalHz-000000081ga-1ePq;
	Tue, 08 Dec 2026 02:50:47 +0000
Received: from mail-pj2-x05.google.com ([2607:f8b0:4864:39::5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalHu-000000081a9-3MvD
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 02:50:45 +0000
Received: by mail-pj2-x05.google.com with SMTP id 98e67ed59e1d1-3b468d0dbf2so647528a91.0
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 18:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698242; x=1797303042; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q1CD6Jcm01uLI/XsGbEHjkJgZoQpD7yQ/2IjdjsW4/U=;
        b=tgiEn2TT5gopooWQ4M7ncDjDcdjoWmGb6Fcjdc4NoPh/ZwfLcfOYsTC1Vjdze8FnVq
         mhMZewfgWzKzPfvDSxiBNKV4z5oHfHosE9EOA6ejqRNejRv83zBoBwk04iegJ93kK3dC
         drXHIrGyYTIlPL73TBz+2IjnLNwDSAHr4GAcbjxuLv1RiZjRDwa8B6h07T0Z5VzsSYXJ
         qqTNHiALBlDweWMjqf0DkVMV8nodXZizNAHssecVLRLejhjizesrPWatiFMOjEalEYgi
         W8cHUNOMm1Vcr7SH/uhvpkCb4TLSqT3dPF8/5qHVfxpqYr3jY4U+JP+Dk0uMD05rNy4t
         Nugg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698242; x=1797303042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q1CD6Jcm01uLI/XsGbEHjkJgZoQpD7yQ/2IjdjsW4/U=;
        b=tHhukXMNWq2grgIUTlR03sGsXq3/MiOtRrZ5JYUX1JhPaDc9EyCBFTCUOMgPnQLy9A
         U17b6kZJVWTeNTr+P/pDkwnGm2xMEJ4h9d3YFHNmyT70TWMF7lr8c8bIDdYKNzLXoDO5
         +xLkxQhca0g+oHpJbOfVsL+jQc7+//X273KlWWdjuj0HPMxtYcNBeP0Ih1njtPWrAu5E
         jvtbY/RDS7ml24KKvPwk7egQbRLoRCnnLcGgEso2d+2tOTEJPr+oHbDoUGd4URKseey6
         xAQRWQ/FYpYRNXbtQC29pVF+G/+tOUynIpcDqwkUel4ntJfuAViPmCHTqHitUWHC5twE
         pAow==
X-Forwarded-Encrypted: i=1; AL+hErFVMu9EP7pPq0VjVONjFcULwR5EbQY8KzNMAmxYDeesMYiICjGjFtOcNAWlyT9bP3MOnCC0/g==@lists.infradead.org
X-Gm-Message-State: AB4q+uHROtnPhbUH3t223ntmLiDSXCytnZNHUxa+6c7jqyt41nVsks9A
	nn1Fd+MuepFUo91pFqSkojVxmxIrLeEPwkBxF7H0BBujX4a653r+eBhH
X-Gm-Gg: AZFdTZdy3VFi6EDFswFDVJ5HtRzjW2lNhoL/msYmHn1Tn6OQYxn0Y1kbbQcmxjWSEcL
	HHd/kEvKuw0RcU46EtHsOkIJDv2opbVcn38wVK4yKG1BnJlaeCLvvIz6EzllcuP+m1e3k9MG/GN
	/sks87cQfQ3kyik/hXwcK0LVA8E7oZf38s8zzs31eMYAUhJv8Nm2881q4LUtbgAzovsNMAX4Dsx
	nSOfTOl1EzKIgMEmqhQW83KWMjYqhHwXefvIbskIE2g/41OcBwLkrKW+SUEi09EGA4HkOEYEAD2
	7iNXMRV9R4a1qCRTQT1TXyZqi3QH0+QN17iLvFtSfLxAlXmu9n73hL5nnS+gH4rH4uXa09NUqC3
	f2qEW5r4mnaJuLkK1cVPSr6BIRPNCCcHvl1PUo/NdNN47HjA5dIFNc+G63+LC01wdBKr5Xnb+i7
	IKUs5aLijoc8KNWBW4RwR+fAZJLd0NS7b4UMewTcjU3TJG6pw8j5WnSFuVWiAN4Q15CHU2rJwjD
	+I95R+PbzB4vl+xdBEt5qt9N2IL3E61uPt32JrJbiWImfQ9d6aRTXboLPYULxjuAqe7h68WbwaJ
	aduYUohz27dYQrF9URqlC283jIqsZ5tjpS30A4FR/Q==
X-Received: by 2002:a17:90b:4c86:b0:3b3:c998:6d6e with SMTP id 98e67ed59e1d1-3b5e066eeb5mr11000903a91.37.1796698241732;
        Mon, 07 Dec 2026 18:50:41 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:41 -0800 (PST)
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
Subject: [PATCH v11 4/8] crash_core: replace for_each_mem_range() with for_each_mem_region()
Date: Tue,  8 Dec 2026 10:49:28 +0800
Message-ID: <20261208024932.2843062-5-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_185042_876719_4444C53B 
X-CRM114-Status: GOOD (  11.13  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

for_each_mem_range() skips MEMBLOCK_NOMAP regions implicitly. Switch the
weak defaults to for_each_mem_region(), which exposes struct
memblock_region and per-region flags, and filter NOMAP regions explicitly
via the new crash_should_skip_region() helper. This prepares for a
subsequent patch to extend the skip filter.

No functional change.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 kernel/crash_core.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index 43c0bb0ddc8f..394a0bbcd01e 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -283,25 +283,34 @@ static struct crash_mem *alloc_cmem(unsigned int nr_ranges)
 }
 
 #ifdef CONFIG_ARCH_KEEP_MEMBLOCK
+/* Exclude NOMAP regions from the vmcore. */
+static bool crash_should_skip_region(struct memblock_region *reg)
+{
+	return memblock_is_nomap(reg);
+}
+
 unsigned int __weak arch_get_system_nr_ranges(void)
 {
 	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* crashk_res + crashk_low_res, +CMA splits */
-	phys_addr_t start, end;
-	u64 i;
+	struct memblock_region *reg;
 
-	for_each_mem_range(i, &start, &end)
+	for_each_mem_region(reg) {
+		if (crash_should_skip_region(reg))
+			continue;
 		nr_ranges++;
+	}
 	return nr_ranges;
 }
 
 int __weak arch_crash_populate_cmem(struct crash_mem *cmem)
 {
-	phys_addr_t start, end;
-	u64 i;
+	struct memblock_region *reg;
 
-	for_each_mem_range(i, &start, &end) {
-		cmem->ranges[cmem->nr_ranges].start = start;
-		cmem->ranges[cmem->nr_ranges].end = end - 1;
+	for_each_mem_region(reg) {
+		if (crash_should_skip_region(reg))
+			continue;
+		cmem->ranges[cmem->nr_ranges].start = reg->base;
+		cmem->ranges[cmem->nr_ranges].end = reg->base + reg->size - 1;
 		cmem->nr_ranges++;
 	}
 	return 0;
-- 
2.43.0


