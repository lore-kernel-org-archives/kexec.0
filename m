Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77416606A31D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 21:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qdssJgSH;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jc1GjuOC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aoT5Z8BDaIGfkwVqbp8aJc4xTeoPt7gYJoNs6osDy4Q=; b=qdssJgSHnX/d/lrvp8+SWUS/1J
	sVhqe81sggme9QupoeLedp1xNazjie/FLyyDICsl/Bk5iDj9EfOv2jSIZsMT3zQWzt2/5o6cGSCzm
	Qt91kJx3eta9Qv0hPV28kr4IMlbDbTHHzRqPScag7pv3wJSfMh7zScZP3kQlyCU9ETwSrDM6ynJ/F
	39MQ7Gt+YW59kSQifsOGxW5dm9IO0qbMFQu6swUDqM8hDvZuf7zcNXfIdk/xrq7QUmGJkgaU92tpM
	xUgJZqs260RN5LJWAVBsP3k98yKKiDUjjMIifvjRT75eBVQOAEcHHPz0JX8gau9mVaTTe+XjQ/MZe
	dhEEBGqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2TY-0000000AN2c-0W8t;
	Tue, 08 Dec 2026 21:11:52 +0000
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2Sd-0000000AMlO-3qTH
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 21:11:13 +0000
Received: by mail-yx1-xb129.google.com with SMTP id 956f58d0204a3-67be9601f31so220354d50.3
        for <kexec@lists.infradead.org>; Tue, 08 Dec 2026 13:10:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796764255; x=1797369055; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aoT5Z8BDaIGfkwVqbp8aJc4xTeoPt7gYJoNs6osDy4Q=;
        b=jc1GjuOCP0zcl3hTcBqX7S0Os4d4BNUoe5zKVQajF87GTqqMpC9KiiQ2UE1/6rJKnf
         KHDB22K2VISi9ul3gAO3/7JunyHzqMeU/RbRuqsAFvJWft/oIBNUEODNIZ+9/xlondkm
         Tum5Mi8umFWOzEeelZpnw3Xhv8xAXWA+/KKc8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764255; x=1797369055;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aoT5Z8BDaIGfkwVqbp8aJc4xTeoPt7gYJoNs6osDy4Q=;
        b=qPe3KO4DsA2josIt7IRbTYCSbCVdzCG9GSmfeNV/ha0X1qKtSSCh5YX9Kb5bktJs6C
         xxK1/9BzYTeiHnsjazBLnnQjRO3i1yw6ak3n20vTBMai8OXACY+hgklhzLZFgQihLwFE
         RCUkWfR9q5DJm1/uXT7eRvgzRuFAhNd3RDb4irXHW3h8G86PNR+MbpmYYpn0AsbwbL8M
         NrsQpL1qAMF5qaQWb2PdOFPHl/3zOXS89nXdCBj2wAonj0pfGcQGiUaDY2PUcoAXzWSR
         oYUmFHxoFLk1iXI5RzeUiQWFzw6QBTIEM8aYF9YY7LL330EFe01KXIbi5UMfemDAJbqw
         t5ow==
X-Forwarded-Encrypted: i=1; AL+hErFJGv80PdgweXiUwpF4PiT/nbD/anumyso/OEzMFxQ7QCW48Hat+7qQLdYPSMidRnxayFbiEQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEaw46MwUnjACqIIV2yiJS0MVCq0nU77Z51UwmYVhn9UYsbioeR
	HBJRsp2CUr/2RBH84K8W3BLY2uPTMUOkjEQY0iQtN4rZrcraqyMc83bvRMSJ78prrZA=
X-Gm-Gg: AZFdTZdsd+ShlaBmE8isAxlLeRtLwe5sw152BNM8dNuNz0EC2v/+Q2gTl77Oi1gBB+w
	60llmCBJD4oVdKP7zaFT9iAXcxkAHE8tyQccsVyKPBlJ7VjjNx7axSvC6/S7OZx/h7oVyyViNvn
	opS/cCQ4gZAzTnIMAZ4eHulzlBF72PlJQlH6HzDbPSfUS4wpXfdNdTuwzeyH3fSjPedZj5aLirr
	ctJ2RGGaHwvFBu4fg8QRWjIAp81cTyCY4HRo76VP0qmolH5OAjIKeMVk00ZcP5mHrkGC2P1eMq/
	H3M6iSY65ig1mdhH5d79rVXh6DRH4eVXZF08jL+sui6gP2noU4JfI2xi55q5cx1GW8nWeIuuEAQ
	/BkQMjg9rvK9v26DneHBkTDRd/JyUr+ZoMyi7XBbqGpzjexAEr4d5H5Ts76z+ALNHJ+t+WhhWHA
	DlDHpx4exTAkg0tEF1SbZeKRj1eUa0hHOsCcHc/OD3SxdSeiwj9rObY/9SE2uFRXnbMMoQQf6cT
	htLNWbtziaHUOIi+EAHwgOn0Net46+WvH8TWGGW7tmmTZM9UjZCnS+CyluZ1st+sgdPPDrjrCY2
	HsXMoHJAVhKPt8+W5iAMZx6r6grQGTtAtwCsHYnYawjnYKoMlFhjN/J6FSLvW84LyAHq5ugJqbq
	LV/RLkjoIaarjUveygNQ8aw036FAq0FL4RNUYVRnJW2MXF8vqKX0dxIV0WkYt4SLRYblO3MpyRG
	CB8PpBmC9fFk+J/DumOgwkyT1xygMuI3JW8R/ZX8lA+8ew7FEv/4jtykLjRdHVDJrx3xyFma0xW
	ffV4/S8WypbM8NDs0U=
X-Received: by 2002:a05:690e:14c1:b0:67d:c50e:566d with SMTP id 956f58d0204a3-6802da59cd9mr155800d50.19.1796764254722;
        Tue, 08 Dec 2026 13:10:54 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cadb6b9sm362048d50.12.2026.12.08.13.10.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:10:54 -0800 (PST)
Date: Tue, 08 Dec 2026 16:10:52 -0500
Message-ID: <1e07fd2938225bcbf5db495c0734b02b41ea9d27.1796764025.git.chris@chrisdown.name>
In-Reply-To: <cover.1796764025.git.chris@chrisdown.name>
References: <cover.1796764025.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH v2 3/3] mm/cma: keep hugetlb_cma areas out of KHO bootmem
To: Mike Rapoport <rppt@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    Muchun Song <muchun.song@linux.dev>,
    Oscar Salvador <osalvador@suse.de>,
    Frank van der Linden <fvdl@google.com>,
    Tarun Sahu <tarunsahu@google.com>,
    Samiullah Khawaja <skhawaja@google.com>,
    Suseendran Bhaskaran <suseendranb@google.com>,
    Changyuan Lyu <changyuanl@google.com>,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_131058_561590_7B62726F 
X-CRM114-Status: GOOD (  21.83  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In Meta production, we have seen KHO set aside about 30 GiB of bootmem
on 64 GiB hosts and about 42 GiB on 256 GiB hosts, all of which boot
with hugetlb_cma=6G. Those totals are from a kernel without "kho: fix
bootmem sizing", where each GiB of hugetlb_cma costs 4 GiB of bootmem,
so about 24 GiB of the 30 GiB on the 64 GiB hosts comes from the area.
With that fix each GiB costs 2 GiB, which is about 12 GiB for
hugetlb_cma=6G. On a one-node test guest with hugetlb_cma=1G and that
fix, the total bootmem is 2564 MiB without this patch and 516 MiB with
it, the same as with no area. Bootmem is released to the page allocator
as MIGRATE_CMA, so unmovable allocations can't make proper use of it. In
our case we have seen allocation failures, and in at least one of them
memory was stranded in CMA.

To fix this, let's allocate the area with memblock_phys_alloc_hugetlb().
cma_declare_contiguous_multi() only exists for hugetlb_cma, so the
single range that it tries first is allocated that way. This has two
effects. On a KHO boot the area avoids the bootmem that the previous
kernel handed over, since the allocation retries when a candidate
overlaps it. The reservation is also marked MEMBLOCK_RSRV_HUGETLB, which
KHO leaves out when it sizes the bootmem for the next kernel.

The area also stops preferring mirrored memory, with or without KHO, as
memblock_alloc_hugetlb() already does for HugeTLB pages. On a
mirror-capable system that doesn't use KHO, hugetlb_cma can therefore be
placed somewhere else. That is intended, since the memory is for
userspace.

The multi-range fallback is not changed. Its ranges are reserved with
memblock_reserve(), which doesn't mark them MEMBLOCK_RSRV_KERN, so they
have never been counted when sizing bootmem. They can still come from
bootmem, and since the single range no longer can, a KHO boot reaches
the fallback more often. That is only safe with "mm/cma: honour memblock
flags in multi-range search" applied first, because without it the
fallback can build the area over preserved memory. Making the fallback
skip bootmem as well would fail the reservation in a case that works
without this series, so it is left as it is.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/cma.c | 47 +++++++++++++++++++++++++++++++++++------------
 1 file changed, 35 insertions(+), 12 deletions(-)

diff --git a/mm/cma.c b/mm/cma.c
index 3e5f69f315db..d91a2b37161d 100644
--- a/mm/cma.c
+++ b/mm/cma.c
@@ -362,8 +362,26 @@ static int __init cma_fixed_reserve(phys_addr_t base, phys_addr_t size)
 	return 0;
 }
 
+/*
+ * For hugetlb_cma, memblock_phys_alloc_hugetlb() retries when a candidate
+ * overlaps KHO bootmem, so the area stays out of it. It also marks the
+ * reservation MEMBLOCK_RSRV_HUGETLB, so KHO doesn't count the area when it
+ * sizes bootmem for the next kernel. Other CMA areas are allocated as before.
+ */
+static phys_addr_t __init cma_memblock_alloc(phys_addr_t size,
+			phys_addr_t align, phys_addr_t start, phys_addr_t end,
+			int nid, bool hugetlb)
+{
+	if (hugetlb)
+		return memblock_phys_alloc_hugetlb(size, align, start, end,
+						   nid, true);
+
+	return memblock_alloc_range_nid(size, align, start, end, nid, true);
+}
+
 static phys_addr_t __init cma_alloc_mem(phys_addr_t base, phys_addr_t size,
-			phys_addr_t align, phys_addr_t limit, int nid)
+			phys_addr_t align, phys_addr_t limit, int nid,
+			bool hugetlb)
 {
 	phys_addr_t addr = 0;
 
@@ -378,8 +396,8 @@ static phys_addr_t __init cma_alloc_mem(phys_addr_t base, phys_addr_t size,
 #ifdef CONFIG_PHYS_ADDR_T_64BIT
 	if (!memblock_bottom_up() && limit >= SZ_4G + size) {
 		memblock_set_bottom_up(true);
-		addr = memblock_alloc_range_nid(size, align, SZ_4G, limit,
-						nid, true);
+		addr = cma_memblock_alloc(size, align, SZ_4G, limit, nid,
+					  hugetlb);
 		memblock_set_bottom_up(false);
 	}
 #endif
@@ -398,15 +416,15 @@ static phys_addr_t __init cma_alloc_mem(phys_addr_t base, phys_addr_t size,
 		 * memory in case of failure.
 		 */
 		if (base < highmem && limit > highmem) {
-			addr = memblock_alloc_range_nid(size, align, highmem,
-							limit, nid, true);
+			addr = cma_memblock_alloc(size, align, highmem, limit,
+						  nid, hugetlb);
 			limit = highmem;
 		}
 	}
 
 	if (!addr)
-		addr = memblock_alloc_range_nid(size, align, base, limit, nid,
-						true);
+		addr = cma_memblock_alloc(size, align, base, limit, nid,
+					  hugetlb);
 
 	return addr;
 }
@@ -414,8 +432,8 @@ static phys_addr_t __init cma_alloc_mem(phys_addr_t base, phys_addr_t size,
 static int __init __cma_declare_contiguous_nid(phys_addr_t *basep,
 			phys_addr_t size, phys_addr_t limit,
 			phys_addr_t alignment, unsigned int order_per_bit,
-			bool fixed, const char *name, struct cma **res_cma,
-			int nid)
+			bool fixed, bool hugetlb, const char *name,
+			struct cma **res_cma, int nid)
 {
 	phys_addr_t memblock_end = memblock_end_of_DRAM();
 	phys_addr_t base = *basep;
@@ -477,7 +495,8 @@ static int __init __cma_declare_contiguous_nid(phys_addr_t *basep,
 		if (ret)
 			return ret;
 	} else {
-		base = cma_alloc_mem(base, size, alignment, limit, nid);
+		base = cma_alloc_mem(base, size, alignment, limit, nid,
+				     hugetlb);
 		if (!base)
 			return -ENOMEM;
 
@@ -560,6 +579,10 @@ static int __init cma_range_cmp(const void *a, const void *b)
  * Create CMA areas with a total size of @total_size. A normal allocation
  * for one area is tried first. If that fails, the area is assembled from
  * up to CMA_MAX_RANGES of the biggest free memblock ranges above 4G.
+ *
+ * This is for areas that HugeTLB pages are allocated from, so the one range is
+ * allocated as HugeTLB memory, see cma_memblock_alloc(). The multiple ranges
+ * are not, so they can come from KHO bootmem.
  */
 int __init cma_declare_contiguous_multi(phys_addr_t total_size,
 			phys_addr_t align, unsigned int order_per_bit,
@@ -577,7 +600,7 @@ int __init cma_declare_contiguous_multi(phys_addr_t total_size,
 	 * First, try it the normal way, producing just one range.
 	 */
 	ret = __cma_declare_contiguous_nid(&start, total_size, 0, align,
-			order_per_bit, false, name, res_cma, nid);
+			order_per_bit, false, true, name, res_cma, nid);
 	if (!ret) {
 		pr_info("Reserved %lu MiB at %pa\n", size_mb, &start);
 		return 0;
@@ -683,7 +706,7 @@ int __init cma_declare_contiguous_nid(phys_addr_t base,
 	int ret;
 
 	ret = __cma_declare_contiguous_nid(&base, size, limit, alignment,
-			order_per_bit, fixed, name, res_cma, nid);
+			order_per_bit, fixed, false, name, res_cma, nid);
 	if (ret != 0)
 		pr_err("Failed to reserve %ld MiB\n",
 				(unsigned long)size / SZ_1M);
-- 
2.56.1


