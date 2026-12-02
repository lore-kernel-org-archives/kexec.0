Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 663BC606A339
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 09:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PXQy9jqC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/ILE6iZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pIAuXWvqPSLpmatT8Z28WTvmr+uEa7NCi9hccso0Zgk=; b=PXQy9jqCsCqDki
	ryd4dmA8sfoDJ4f1PHLRAAOHfCyaBgDnods6A91Myn9TWsCMKbNBxeQrCzVH1/QbTvgQSqrntmpI/
	Nm2LhvqIIcfgC6LcB4zjvtj5sIGL9w1Si2oI/etX4XWRkEa5JRLVrHTa+cr+h/BXO2V+HEKTdq24F
	Ls24O22zEsLm4tLsUw0nAb09FL1mp/JBbx+c5eMKFiclBATfjPCjImXEGt8MM5JwBZ/qY0/xMc8KH
	yH/3UxwOEassLPeZshsQdDecSxQx4HqkziFMReWaZE/9S52Z8oVeO1TYKqvXyYb9D0DRN1OT9ETAr
	k/xP+o8UWp8m0yw6V0fA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgOs-0000000AmV6-0WQN;
	Wed, 02 Dec 2026 09:13:18 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgOp-0000000AmSD-1wrM
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 09:13:17 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so5527430a91.2
        for <kexec@lists.infradead.org>; Wed, 02 Dec 2026 01:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796202794; x=1796807594; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pIAuXWvqPSLpmatT8Z28WTvmr+uEa7NCi9hccso0Zgk=;
        b=p/ILE6iZCW3PFaz7UOOit7+nKC2KT+wtAFLyFhEFSl6n1NRmkdaQIYiPIhsHXua2Dk
         uSs/TIINdVeMDKa+6eLgcjQv0EpMQU6z7EokIiyN23V1nQHwtqJZb9Y1dD6GdWdbxzaQ
         CGw8qsB/ckNJKsd3aiFGS/sm/6pS/+SCRitFPjnI93VlYhAjk+zcS3H2fstcmgVGnrXM
         j44uHz8fJ8bI/Io4rvPKgB/VXoM5ZSiD6548gOACb/0qj6XUNdTBe6AOnEvETtr/zj2H
         ll3q0Yg0D2K54LSQVY2A6RSYur798Q5oJUUMhR66W2QMpE44kaJOtXmk5S1nOQD6k5io
         L/0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202794; x=1796807594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pIAuXWvqPSLpmatT8Z28WTvmr+uEa7NCi9hccso0Zgk=;
        b=wON75IL8Pu9v8oGnH5iLQEqpRnM9qHxQNVHpEbJ6qaG9trBJRk9ov+j5WrT4Tq/sZG
         yUYVhocZxT3K/WyI0+f8JAg0+SlItvgqXJ522pzKzHR4oFYGUEIiCHkXyeGNHyNQBjVU
         yeWXSXaFmHFToWQoZ4r66gX4sjqNiz8/TVqf/fAAN40mQWT0N4ngM54q7oIPwiP2fFV7
         /63dkXpVnTif6fQYVfMCY3ymMYGAKQq5hECFGrsVcgaBV7ZIKpsEfkzpH7gTA1crogv5
         LgTAL/pI5kkNHzI24HTH5g8wofbvNnMHDYObQuOdFj38q3Mona6s7naZfVXrYIRIhitY
         gCPg==
X-Forwarded-Encrypted: i=1; AL+hErFvnIcFV6gu33u30/mMNuVjTGuMZ8P8jsFicFsW+yYUiAtiWhzGvFqSPMOxM0zZsdVl62y8Cw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+TCx1eDjL/N/b+oUpZftqTLi/oxy0CHRC2YmmPz+1RICOSDO2Z
	TEferTSgTBM7AVqCHxfougIuR2KjnT7ebxXb+FvGCSuHo0jhfgxNe5wR
X-Gm-Gg: AZFdTZdXqlCPd0MPA2u+bBJl+lK+4JQBEljvuKEYXMnjdFgc8tFZpYPRexCXgQpdzuW
	GnPSQBW7cgqjSQ33drS3qtaEyIVoAQ+sZ80YyzioV68tC1eVOmS52NRVKelWAzaNElYbbJmDU8H
	F72DEkVVHxiswPDbOnZ+WodbD5qlCmm6lY9lyMZ2ymAmneDFKspiLGxBgK9wMrVCIhGKWwayCrS
	sFwRWPVtV9um2es73EgmZ5Rn67s7xlh9DVSOzoJjl57PUB3rBKtMGjXQg/yFMjAaCWsslOhoLKQ
	Sorw/CTxN714ykCsApZiVkn/SovPo7XxqnpwQRYE+V9PrQCoUSQZpB7Blt5yhf/ZYY79Bw7jpnb
	vLN52H4p1tDQHirLByCVqaNQjuVmT2LK+RsB92oNrUmL5FbdBB6QbEWVVUGuBnhtOu2Cuu+SR4u
	db+oh2DfGiFucExJATY8uYhKL+9oso0U4urygyV3Pb5zj/7CEL6sxtb4t0i0S2FiSVWPlfb8o5A
	ldBaVow6LFiH/INg/9rBJquUgQjS7R83SxAyJkalr6m3AoMDRsEcCd97Puzc/ie/s4hh2QSNvQ8
	KCjPaOjwotp3tXmwPT9E2qSCOnhuca210tqmMDipFL6XdE3vlVMr0hJkUA==
X-Received: by 2002:a17:90b:3810:b0:3b4:ac3:8af2 with SMTP id 98e67ed59e1d1-3b41c9cf6famr37406494a91.27.1796202794470;
        Wed, 02 Dec 2026 01:13:14 -0800 (PST)
Received: from mi-OptiPlex-7060.mioffice.cn ([43.224.245.234])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm65347467a91.16.2026.12.02.01.13.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:13:14 -0800 (PST)
From: Wen Jiang <jiangwenxiaomi@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	linux-mm@kvack.org
Cc: Barry Song <baohua@kernel.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	David Hildenbrand <david@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Leo Yan <leo.yan@arm.com>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	kexec@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wen Jiang <jiangwen6@xiaomi.com>
Subject: [RFC PATCH 3/4] mm/vmalloc: try smaller block sizes before base pages
Date: Wed,  2 Dec 2026 17:12:11 +0800
Message-Id: <20261202091212.363755-4-jiangwenxiaomi@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
References: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_011315_517741_12F3792F 
X-CRM114-Status: GOOD (  23.99  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wen Jiang <jiangwen6@xiaomi.com>

When a huge vmalloc allocation (VM_ALLOW_HUGE_VMAP) cannot get enough
pages of the requested order, __vmalloc_node_range_noprof() frees
everything it got, including the huge pages that did succeed, and
starts over with base pages. Sizes in between, such as arm64's
CONT_PTE, are never tried, so under fragmentation the area ends up
fully mapped with PTEs even though much of it could have been covered
by larger blocks.

Instead, allocate the area level by level, from the requested mapping
size down through the smaller sizes the architecture can map, e.g.
PMD -> CONT_PTE -> PAGE, keeping whatever was already obtained. Each
level asks vm_area_alloc_pages() for as many whole blocks of its size
as fit the remainder, and maps what it got with its own shift; the
rest is left to the next level. The next level is picked from what is
left or, if the level could not be filled, is the next smaller size.
VM_REQUIRE_HUGE_VMAP does not fall back below the requested level.

Since the level only goes down, each level starts at an index that is
a multiple of its block size, and the area is aligned to the requested
mapping size, so every run is suitably aligned for its shift. An area
that is fully backed at the requested level is mapped in one go, as
before.

page_order is set to the smallest level that was used, so the page
array can still be walked in steps of 1 << page_order. Since it is set
after each run, VM_HAS_HUGE_VMAP gets set as soon as one run is mapped
with a shift larger than PAGE_SHIFT.

__vmalloc_node_range_noprof() no longer retries the whole allocation
with base pages when __vmalloc_area_node() fails. For a page allocation
failure the fallback has already ended at base pages. Mapping with
base pages needs more page table pages than with huge pages, so
retrying after a mapping failure is unlikely to help either, and the
page array would only shrink by the rounding up of the size, which the
next change removes. __GFP_NOFAIL is still honoured by
the order-0 level, the page array allocation and the mapping. The
retry is kept for the case where the vm area cannot be found with the
huge alignment.

Suggested-by: Barry Song <baohua@kernel.org>
Assisted-by: LLM
Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
---
 mm/vmalloc.c | 50 +++++++++++++++++++++++++++++++++-----------------
 1 file changed, 33 insertions(+), 17 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 595b07a6cc3d1..5edc6bd20969b 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -4112,14 +4112,12 @@ memalloc_restore_scope(unsigned int flags)
 }
 
 static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
-				 pgprot_t prot, unsigned int page_shift,
-				 int node)
+				 pgprot_t prot, unsigned int shift, int node)
 {
 	const gfp_t nested_gfp = (gfp_mask & GFP_RECLAIM_MASK) | __GFP_ZERO;
 	unsigned long size = get_vm_area_size(area);
 	unsigned long array_size;
 	unsigned long nr_small_pages = size >> PAGE_SHIFT;
-	unsigned int page_order = page_shift - PAGE_SHIFT;
 
 	array_size = nr_small_pages * sizeof(struct page *);
 
@@ -4146,12 +4144,34 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
 	 * potentially dangerous (pre-mature OOM, disruptive reclaim
 	 * and compaction etc.
 	 *
-	 * Please note, the __vmalloc_node_range_noprof() falls-back
-	 * to order-0 pages if high-order attempt is unsuccessful.
+	 * Please note, the allocation falls back to smaller orders and
+	 * finally to order-0 pages if high-order attempt is unsuccessful.
 	 */
-	area->nr_pages = vm_area_alloc_pages(
-			vmalloc_gfp_adjust(gfp_mask, page_order), node,
-			page_order, nr_small_pages, area->pages);
+	while (area->nr_pages < nr_small_pages) {
+		unsigned int order = shift - PAGE_SHIFT;
+		unsigned long left = nr_small_pages - area->nr_pages;
+		unsigned long nr;
+
+		nr = vm_area_alloc_pages(vmalloc_gfp_adjust(gfp_mask, order),
+				node, order, round_down(left, 1UL << order),
+				area->pages + area->nr_pages);
+		if (nr) {
+			area->nr_pages += nr;
+			if (vmalloc_area_map_range(area, area->nr_pages - nr,
+					area->nr_pages, shift, prot, gfp_mask))
+				goto fail;
+			set_vm_area_page_order(area, order);
+		}
+
+		/* No smaller size left, or huge pages are required. */
+		if (shift == PAGE_SHIFT || (area->flags & VM_REQUIRE_HUGE_VMAP))
+			break;
+
+		if (left - nr < 1UL << order)
+			shift = vm_shift(prot, (left - nr) << PAGE_SHIFT);
+		else	/* this level failed, step down */
+			shift = vm_shift(prot, 1UL << (shift - 1));
+	}
 
 	/*
 	 * If not enough pages were obtained to accomplish an
@@ -4165,21 +4185,17 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
 		 * - a pending fatal signal
 		 * - insufficient huge page-order pages
 		 *
-		 * Since we always retry allocations at order-0 in the huge page
-		 * case a warning for either is spurious.
+		 * Huge page-order allocations only fail here when huge pages
+		 * are required, so a warning for either is spurious.
 		 */
-		if (!fatal_signal_pending(current) && page_order == 0)
+		if (!fatal_signal_pending(current) &&
+		    !(area->flags & VM_REQUIRE_HUGE_VMAP))
 			warn_alloc(gfp_mask, NULL,
 				"vmalloc error: size %lu, failed to allocate pages",
 				nr_small_pages * PAGE_SIZE);
 		goto fail;
 	}
 
-	if (vmalloc_area_map_range(area, 0, nr_small_pages, page_shift, prot,
-				   gfp_mask))
-		goto fail;
-
-	set_vm_area_page_order(area, page_order);
 	return area->addr;
 
 fail:
@@ -4335,7 +4351,7 @@ void *__vmalloc_node_range_noprof(unsigned long size, unsigned long align,
 	/* Allocate physical pages and map them into vmalloc space. */
 	ret = __vmalloc_area_node(area, gfp_mask, prot, shift, node);
 	if (!ret)
-		goto fail;
+		return NULL;
 
 	/*
 	 * Mark the pages as accessible, now that they are mapped.
-- 
2.34.1


