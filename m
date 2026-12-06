Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3DC9606A31F
	for <kexec@archiver.kernel.org>; Sun,  6 Dec 2026 21:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qh69TQF1;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wfY4MpEL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ei3SY2QiEcR3Wyk8RikZdz0wiagnNWv+ULFt8W0bAOA=; b=qh69TQF1XatMWUPRGuE11RQ/JS
	sPMHdEY5PBl5bqOqmiT3kJSVEjH+oVDxL3m/vTREZC/5XxnBf6dw5UmhAaiK5DovHHmNnD1pobNeC
	ux4PfbMtsNJYD9533+cK84yzZSRKVtwZxM7KP1pofawR61FnDF7taAZ+rG6Q1SE/8HxSBdSA8fzjK
	pvg9Z+ubA2/r/YGfQjvrtKT1Gyu+skGZR/TtJ2iF+X/hUWgtmT/79uWst75r/JEN5yyRKlUDMIbd0
	4+5pi/Vfp2tRnrYgNZeyIS+SvUnk9i/nl1gYcbIwHI77vsHnye99m4KkJz6wvVat08G5D0LuUnXHg
	unll/Xpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJzR-000000047Er-050K;
	Sun, 06 Dec 2026 21:41:49 +0000
Received: from mail-qk1-x730.google.com ([2607:f8b0:4864:20::730])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJzG-000000047EU-3PcZ
	for kexec@lists.infradead.org;
	Sun, 06 Dec 2026 21:41:43 +0000
Received: by mail-qk1-x730.google.com with SMTP id af79cd13be357-949657a20d7so260797685a.1
        for <kexec@lists.infradead.org>; Sun, 06 Dec 2026 13:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796593297; x=1797198097; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ei3SY2QiEcR3Wyk8RikZdz0wiagnNWv+ULFt8W0bAOA=;
        b=wfY4MpEL5LtVdgjFGq5fuTd1FzDB/ylVCjTmHBT7darD/urMWOkwX60U1ur1qJYGpD
         Y3dk5PrlW8lkqbVHCr3gl/5lHCQYJuolW8aSY30roBZIp7/GincxtwV0097pP3JsXPMU
         wDp13MeYviOtxiREnPYNqbAUCqpDmuciuoFE8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796593297; x=1797198097;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ei3SY2QiEcR3Wyk8RikZdz0wiagnNWv+ULFt8W0bAOA=;
        b=Ed4SlA4c3wyhM8mgqyt8WNiOpCrWIDnBjeiQDyHjul9s9GyQwc19zU44zLp/XD8oCL
         jYYOv/+gqmsijM/rJnstP3ihpSWqPl6hKNBEh7CcaJu9/604uHqOxu50SC9MINVI2nAw
         p6llIPsusCqnXeotMe6HQmuCp9YAxdsn25XrCBQhtjfzg500AxH1JXZlwsZQCElPkjOy
         wyRmCJe13TewfmbLiXVifsCUD4+NhsmZJmljcc6vlzpIUegC5+v9QV6XMo53U3jpbzxW
         o5XKylwxnBA/EO3+wzoPZlR0eNRWHdDmQdXloqN4mz3ymRYkCHk7OYPERsvLnB+5xd97
         NGmQ==
X-Forwarded-Encrypted: i=1; AL+hErFrwDltsCu94uJksEsg7YxAiYOF4ut0urZ0x1kagwp8wVGMn6NHwY0hMjdSZH9S9V4rQo+WRQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEwMdZcw3ITtq7DqG1dDnNSZuljPxWt1jCRJAlSWvF4jJrcgkgN
	DvHUOcJtcVAY5/lzmRv4CO/WBqCKZY0qNBWdSFkDzfZ52TuspkCcsruHviL9TqbqhayHvRs9YgO
	GW3djhnzidSqfWsI=
X-Gm-Gg: AZFdTZew4RHywroSD61isBuSNotn5UzthYdsQ28txyVZH6A64TpFh32sQ5gZYfAF2/3
	bBgYQ1AL8GCsMCUADbzteDVoWOYVHTk1Vt6bBYA300zPgdNpgHtUN0xvVm1RkUN3NUQ5IZAaD6P
	WbGDbotwupTw7HTyW8RxnbYvHHd+CKsDEn+IhkcJ4oIsYYrJ0xX0PtOyKopFxi2PAcaEYzZP2F6
	PdovAN7Iom9ELOhxEIRVFhHvg3cgIf+RDt08goZiYiQSe/rK1dUT2lasM3rDnNpQltsgMNA5ecU
	Rz907laprrqFWgw1/iv/q6ook0XmP0AMrx/GR0duW5glnkOmqM+QHsBRW4s2Yprg5GLbduVbSn2
	sj1E8OuYEDjPpxHJ71cFQUaNMGXAtXzpMAkjZRc8GD2YRtLQETAcXkxMcfKv9kcHGFqWxtysZdF
	LpjHZFofULRvPThRpkRd5vWDIk/kDjoKGiMiucyV6xk0e2IR/mWTC992hfOeXvEiEnnuzUvdkzf
	IC7S1IbgIMPg1VX6e3H9m4NDcS3toyh/JcyrKHGPyR1pWkbfbFI3/N03k5ztN0fhHLZCFMHSDl8
	2zg+P3Qe9+KNWBW5bSxhXenelZ0JhmEpHOGm9TEAD9/D10df6KsE30Pjywg18inYaY9VxJBlRXJ
	P1YZ8mGMKrLC3WrPnvblmsHwV+1wLj7fFgJ7eNsrmqkn0e6fIKGQMElQ32A6gBoxi8GiEqMoE0T
	3uZNzV+aTNet5RqgADFrPYoGDrUdgEfPH39MP08Jg48b82+hmgqQi68KjT6vElIVh91ZMuJYroo
	+ODc6UpvbG8xYv8qY9rokg=
X-Received: by 2002:a05:690c:6383:b0:8b3:5121:3d7d with SMTP id 00721157ae682-8b660d4aaabmr38033377b3.30.1796592914332;
        Sun, 06 Dec 2026 13:35:14 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660869004sm37285157b3.10.2026.12.06.13.35.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:35:12 -0800 (PST)
Date: Sun, 06 Dec 2026 13:35:10 -0800
Message-ID: <1551e5c9a0655c307015b88380590c8bdb86c891.1796592593.git.chris@chrisdown.name>
In-Reply-To: <cover.1796592593.git.chris@chrisdown.name>
References: <cover.1796592593.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH 3/3] mm/cma: keep hugetlb_cma areas out of KHO bootmem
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
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_134138_881121_124DE55E 
X-CRM114-Status: GOOD (  20.72  )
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

The multi-range fallback is not changed, so its ranges are still sized
as bootmem. But the single range can no longer overlap bootmem, so a KHO
boot reaches the fallback more often. That is only safe with "mm/cma:
honour memblock flags in multi-range search" applied first, because
without it the fallback can build the area over preserved memory. Making
the fallback skip bootmem as well would fail the reservation in a case
that works without this series, so it is left as it is.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/cma.c | 45 +++++++++++++++++++++++++++++++++------------
 1 file changed, 33 insertions(+), 12 deletions(-)

diff --git a/mm/cma.c b/mm/cma.c
index 3e5f69f315db..c035e67e9353 100644
--- a/mm/cma.c
+++ b/mm/cma.c
@@ -362,8 +362,24 @@ static int __init cma_fixed_reserve(phys_addr_t base, phys_addr_t size)
 	return 0;
 }
 
+/*
+ * Importantly, we mark the reservation as MEMBLOCK_RSRV_HUGETLB which keeps the
+ * area out of KHO bootmem.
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
 
@@ -378,8 +394,8 @@ static phys_addr_t __init cma_alloc_mem(phys_addr_t base, phys_addr_t size,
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
@@ -398,15 +414,15 @@ static phys_addr_t __init cma_alloc_mem(phys_addr_t base, phys_addr_t size,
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
@@ -414,8 +430,8 @@ static phys_addr_t __init cma_alloc_mem(phys_addr_t base, phys_addr_t size,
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
@@ -477,7 +493,8 @@ static int __init __cma_declare_contiguous_nid(phys_addr_t *basep,
 		if (ret)
 			return ret;
 	} else {
-		base = cma_alloc_mem(base, size, alignment, limit, nid);
+		base = cma_alloc_mem(base, size, alignment, limit, nid,
+				     hugetlb);
 		if (!base)
 			return -ENOMEM;
 
@@ -560,6 +577,10 @@ static int __init cma_range_cmp(const void *a, const void *b)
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
@@ -577,7 +598,7 @@ int __init cma_declare_contiguous_multi(phys_addr_t total_size,
 	 * First, try it the normal way, producing just one range.
 	 */
 	ret = __cma_declare_contiguous_nid(&start, total_size, 0, align,
-			order_per_bit, false, name, res_cma, nid);
+			order_per_bit, false, true, name, res_cma, nid);
 	if (!ret) {
 		pr_info("Reserved %lu MiB at %pa\n", size_mb, &start);
 		return 0;
@@ -683,7 +704,7 @@ int __init cma_declare_contiguous_nid(phys_addr_t base,
 	int ret;
 
 	ret = __cma_declare_contiguous_nid(&base, size, limit, alignment,
-			order_per_bit, fixed, name, res_cma, nid);
+			order_per_bit, fixed, false, name, res_cma, nid);
 	if (ret != 0)
 		pr_err("Failed to reserve %ld MiB\n",
 				(unsigned long)size / SZ_1M);
-- 
2.56.1


