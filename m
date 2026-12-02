Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7AB7606A322
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 09:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MdnDRsBy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DjV177aN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C16s4ej7Fh7kpzAsYWTPdagUyQ2ddZCLomyS2sGhoIY=; b=MdnDRsByi9Ut7S
	QwDncp6uu9/9x32pSLd23AVwpQY6Pwk8m2rSJc+mjZRvLYdLI6tS3zgD1SpX3Ut7NCE3+lq6ipv3j
	GgTcjDOhcmbA3TOePC0pq2sQedDADkXfJG3EpkD5sHGHarV5iTjU7qwNzC1sGnh7ZJvc1E22Ajqpy
	6kn061plJhDCs5H33JvAW84w3sfzBm9pWMUxANQyv1u3/ne9okjSO1SVE6ED/LPqQzWuZNZkYL75Y
	4fkCcZixyYl4biykM0+DB3e+RHg9wo7whQ2i8rIbmbXvhDmaI3yC33KvfVCvVvsFmtxjBi4Aev+bQ
	3vQzO6MB0b9RfyEb6Sqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgOg-0000000AmLI-2PSm;
	Wed, 02 Dec 2026 09:13:06 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgOc-0000000AmIx-0Mmv
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 09:13:04 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso7559348a12.0
        for <kexec@lists.infradead.org>; Wed, 02 Dec 2026 01:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796202781; x=1796807581; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C16s4ej7Fh7kpzAsYWTPdagUyQ2ddZCLomyS2sGhoIY=;
        b=DjV177aNdLMG0BwGDZSOsg5U0lZ2T1FijhJOu+qMzsKpGKPn4+fZ1AL7BiPob7tALc
         gStSZbbOUb3AUH0PrTJZDvPuD3ULy3vL0qM5624NMWDQ5WeIuSYmZTfdzRwkEjRPeNqy
         8WUiwYeOVFK8WERJ63OaqnrLNxOs3dtIp0vUs4b5IymUU4fxmVdIzxxcNnxMSa6BgnYW
         reraC1t5jz/YY9ecn9rXh07zpuWhBsPE/va8p04VWHyuDozy2hrUxrKxildjl2nKSaKk
         TcaiTCt2kuScUfyJb98RMFwb8NozTIMEAQJaA/HNqt0spNBzyhQ+N51eMroJW3+/6SrR
         GKLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202781; x=1796807581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C16s4ej7Fh7kpzAsYWTPdagUyQ2ddZCLomyS2sGhoIY=;
        b=N0NKNXs3Y1zHx6+KsSYMUUlPXFzMd/6fIyyydYf5CACsN2ZtiX4gDPf8Kqafc5vNJF
         z5SYcbEpVXEan7W3l52CKf0Qjl1C4w73dwqZsw5UwSTqZpRVRFcCx95N6bKV58AkzzdO
         //lrjiAvJIGnCEbAyLG/dzwqsXcfcjLqUlW3TR2t+px3c7143fAY86VJGoUYnk/WxsTG
         C8mr5unSkUAZJ1rEA4yOLsKvVSA/UtUoB4vyHP5ZhxCgKD+zblbD73yv1ESD+EKXUmzP
         TOfHxoW/psbpWiS9dINr/P1KeyO4adC+mBV1/ezoZZlkgVxyzFZNVEzCe0Zq4DXNRQrN
         I0PA==
X-Forwarded-Encrypted: i=1; AL+hErF1EB0nBvRluWkb0sEt0BRDN1TxyBgJsrQqY3TuLI+yee1DhIxO8gjMWCyAG9sbo4QXhFPuzQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z+mGmRukJdFwzvhtXy9apQp79/HY8ivhReRmqhyfWv5CuGyOvas
	X0HQngwIX70yZNwOmyROqZqLw54GkapGfndi0g0zjp4cBq0iT1f4YuHw
X-Gm-Gg: AZFdTZfeeiFb3TOoanaVS9i3AuE3PR+Gmm5rQycxzWjUNz9d7uJf9k+th4oPhck3ZU2
	dHX2NCJkb7HQ96iO55ouwp5MNHvmhOaUqizunWmBdFVxCWGih+rD17dzLnBt9xNYRp4HygN/n9o
	a4zWcMrCIn53WzyA5LfM8kRvjXa2yVmqXoWyt7OKRx9YfQ5Qe9tQgrGEfhEr8nT9CsQ37FBxvee
	LKxx5DBehWdmyuyMxbUFMsHjt5ApaQghrjrB6tYLQnlvyUvSd/4mHxu+YigJLKQEbXRn1vHA4dh
	Yk9un3S2tQPds7U/o2HAnQI1QNSReELT+aOb1AKQkBWZvM96DPOMM+kk1Cq3gvpFdXT0YXQdUjX
	vtyNtbeCdoVMo1UYBsJB8r71Y9WVjRPza+r7zdSEiDLCrsGkklvIqQUWhr/TDmfqbM7h2Z7k/HN
	0dtiwZfiqnglgvRrvEQcMfQ8mnfFRIBklUyp2LUaHqWxOSW38MBTkZj951sT2mBlQFC8HMMwvDm
	onjwztRqxah8qo9tjuN4ctQIcjodU5h4hQVEGpmIpsg1lVCwLFpF9Cyyel0e8fsCCGCHqUcCXyf
	+ihmI5jreV4cFCFZID9YHdSbW4VFjzmEtUWRrB4P7kzkjbHJ3k3VmwPihQ==
X-Received: by 2002:a17:90a:d444:b0:3b4:15e3:3a53 with SMTP id 98e67ed59e1d1-3b41cb53acbmr40857818a91.66.1796202781144;
        Wed, 02 Dec 2026 01:13:01 -0800 (PST)
Received: from mi-OptiPlex-7060.mioffice.cn ([43.224.245.234])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm65347467a91.16.2026.12.02.01.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:13:00 -0800 (PST)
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
Subject: [RFC PATCH 1/4] mm/vmalloc: extract vmalloc_area_map_range()
Date: Wed,  2 Dec 2026 17:12:09 +0800
Message-Id: <20261202091212.363755-2-jiangwenxiaomi@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
References: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_011302_140377_52C2D0DC 
X-CRM114-Status: GOOD (  17.55  )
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

Move the mapping of a vmalloc area's pages, including the gfp scope,
the __GFP_NOFAIL retry loop and the failure warning, out of
__vmalloc_area_node() into vmalloc_area_map_range(). It maps the pages
[start, end) of the area, where start and end are indices into the page
array, with the given shift.

The warning for a failed mapping reports the size of the mapped range
instead of area->nr_pages. Both are the same at the only call site,
which maps the whole area.

__vmalloc_area_node() still maps the whole area in one go. A follow-up
change will map an area in several runs with different shifts.

No functional change.

Suggested-by: Barry Song <baohua@kernel.org>
Assisted-by: LLM
Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
---
 mm/vmalloc.c | 64 +++++++++++++++++++++++++++++++---------------------
 1 file changed, 38 insertions(+), 26 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index aeb1cd4a53850..eb28dbd29c2e1 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -4005,6 +4005,42 @@ vm_area_alloc_pages(gfp_t gfp, int nid,
 	return nr_allocated;
 }
 
+static int vmalloc_area_map_range(struct vm_struct *area,
+		unsigned long start, unsigned long end, unsigned int shift,
+		pgprot_t prot, gfp_t gfp)
+{
+	const gfp_t nested_gfp = (gfp & GFP_RECLAIM_MASK) | __GFP_ZERO;
+	unsigned long addr = (unsigned long)area->addr;
+	bool nofail = gfp & __GFP_NOFAIL;
+	unsigned int flags;
+	int ret;
+
+	/* __GFP_NOFAIL and "noblock" flags are mutually exclusive. */
+	if (!gfpflags_allow_blocking(gfp))
+		nofail = false;
+
+	/*
+	 * page tables allocations ignore external gfp mask, enforce it
+	 * by the scope API
+	 */
+	flags = memalloc_apply_gfp_scope(gfp);
+	do {
+		ret = __vmap_pages_range(addr + (start << PAGE_SHIFT),
+				addr + (end << PAGE_SHIFT), prot,
+				area->pages + start, shift, nested_gfp);
+		if (nofail && (ret < 0))
+			schedule_timeout_uninterruptible(1);
+	} while (nofail && (ret < 0));
+	memalloc_restore_scope(flags);
+
+	if (ret < 0)
+		warn_alloc(gfp, NULL,
+			"vmalloc error: size %lu, failed to map pages",
+			(end - start) << PAGE_SHIFT);
+
+	return ret;
+}
+
 static LLIST_HEAD(pending_vm_area_cleanup);
 static void cleanup_vm_area_work(struct work_struct *work)
 {
@@ -4078,21 +4114,13 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
 				 int node)
 {
 	const gfp_t nested_gfp = (gfp_mask & GFP_RECLAIM_MASK) | __GFP_ZERO;
-	bool nofail = gfp_mask & __GFP_NOFAIL;
-	unsigned long addr = (unsigned long)area->addr;
 	unsigned long size = get_vm_area_size(area);
 	unsigned long array_size;
 	unsigned long nr_small_pages = size >> PAGE_SHIFT;
 	unsigned int page_order = page_shift - PAGE_SHIFT;
-	unsigned int flags;
-	int ret;
 
 	array_size = nr_small_pages * sizeof(struct page *);
 
-	/* __GFP_NOFAIL and "noblock" flags are mutually exclusive. */
-	if (!gfpflags_allow_blocking(gfp_mask))
-		nofail = false;
-
 	if (!(gfp_mask & (GFP_DMA | GFP_DMA32)))
 		gfp_mask |= __GFP_HIGHMEM;
 
@@ -4145,25 +4173,9 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
 		goto fail;
 	}
 
-	/*
-	 * page tables allocations ignore external gfp mask, enforce it
-	 * by the scope API
-	 */
-	flags = memalloc_apply_gfp_scope(gfp_mask);
-	do {
-		ret = __vmap_pages_range(addr, addr + size, prot, area->pages,
-				page_shift, nested_gfp);
-		if (nofail && (ret < 0))
-			schedule_timeout_uninterruptible(1);
-	} while (nofail && (ret < 0));
-	memalloc_restore_scope(flags);
-
-	if (ret < 0) {
-		warn_alloc(gfp_mask, NULL,
-			"vmalloc error: size %lu, failed to map pages",
-			area->nr_pages * PAGE_SIZE);
+	if (vmalloc_area_map_range(area, 0, nr_small_pages, page_shift, prot,
+				   gfp_mask))
 		goto fail;
-	}
 
 	set_vm_area_page_order(area, page_order);
 	return area->addr;
-- 
2.34.1


