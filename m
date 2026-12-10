Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D27606A327
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 12:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TUbvXCD+;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=e8rPw2t+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FnR/rrpCz029etEFVOc6a9szzFQ6mc1PUEjAoTCTMXU=; b=TUbvXCD+FV9ctY
	TGaqy4Z8ykQywydYOkxT9GOHtnZeqnvm3lnuXW57WPdEUcLfdah9UJ/7/B9xwD9tCNuRy3wM03krn
	ayDbB5toLXcSXBIwlIuc37LDU5TRAjw+uhoBqvHSDAgp4fauGYjvQhnj4Z5t1bBqnD78mSbRBxi3N
	So89X6Rd37h5EyPoY8qmWXkTsPDZ5TbSliKXRugeMVhNSXm/XKCxZ4+9A/W5Fo7baqWU6hpg6K5Vx
	s53x7Wqze+9PheNyOfeO3WIiEhMi1xCeo3lbX2P6dBoYemszzw+cbNI/+8utJCKdM3grw1uoUJzmO
	vjMTlVUlVlhrGzBwBTYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdAb-0000000EyIw-2ngq;
	Thu, 10 Dec 2026 12:22:45 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdAZ-0000000EyHY-1aKJ
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 12:22:44 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4a32576da88so1263418f8f.3
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 04:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796905361; x=1797510161; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FnR/rrpCz029etEFVOc6a9szzFQ6mc1PUEjAoTCTMXU=;
        b=e8rPw2t+88INt+nLZXI+ccbnrrvhlLlbDVuhKxwYh2MZJ4EXjhGrjXIH9JvlbXO6fL
         j4BHiGzQLJ6+E52CoBTCluWsAU0oOPZHvIK1lN8zTsGuHH23a8dNJ4lzcRXoRg4/W1/o
         DhNOUMIfm39wYO7eAX1jdmAe0fzo9juqfnGPUMZHoVRhbUyEZGVxsN5zgOcxxu8USfTb
         VGLTXx4SwJbxk9HqTpzDkxYiQ4kDTk4jy3oBLF/VOM4bnYQKilGGinSDGbBjVT8OT2ws
         APhHIUXMdPRzF2CxPe475cYj4Re7LGOtj13ySHAaab9V7/Z7nJXxbRTves1Lu9+F+5HJ
         u4Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905361; x=1797510161;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FnR/rrpCz029etEFVOc6a9szzFQ6mc1PUEjAoTCTMXU=;
        b=EpigswWZBLWk7bkvb/Fpu1XRoxbprL+7Xy6D2iCP+kW9QKD9J6upAvGH33iL7FPYCI
         aaAYEl+f5xfWWAN8/VZIgJuLiYa8iVROFsYqdTVhAziGF8f04acOwbr6cn6giEiuUwC5
         APJiuxFqcs5oRNWPiM2Irg5R4gr2exi4d5c1kKP+ni4iKVi1UFeyivJFzHeMWBvzHUa+
         ZCkFyZvVObB+6GADPNV4T2E7QO1ZyT/2G7EdaTJe/Yvd3yaWqiUWONt6iL2MZ9+efR7i
         Tocw2+vhNWcq6uN4tpcnLZEO4KF/98C2xRWo6ExGIMQK2GhztqTTs/0pBUoPqw82xsDv
         DVqg==
X-Forwarded-Encrypted: i=1; AL+hErF5n3Boz1x5e5X7V5VDrw6w/5QQFfTwzUJ/9NiPOEmeh+8saasIlPIYdX9sJIJh9wbCRvm8pg==@lists.infradead.org
X-Gm-Message-State: APuU4Z83gNpJI1Yek9wXBZbNfNnpDZAhlZl9TwCl87pIUDVMq17gA0Pj
	3dhQZDIf2vYpbNEAoQXuSMUIfWBjetma9F1yPqixIsKrMA4JhmWwN5Pja95SzGOb4Jw=
X-Gm-Gg: AZFdTZfyLQRHkP2zAMaWuOXPVGLBvVhwcF1vu79AKOrQx62mvSkPljdnjjr1F4quWyw
	fgD1uNNjHxfvU3c4RenoQ/Wpvy8RLxPsEA6xy03SsAVvxwAhQScVxCxnUhl5FVgnCC3yw2cO3V7
	2UdiBOGmv7XOVxjxWjNwATVlbrzYdOHhNYX3YigHc+dHNQvbV5N4slYQNJsWICrdddN21s45a5d
	WHeycFaNZeV0EiXsgHnKSX27P//X8YZW6Jit0ouso0xG7/a9JyNr+lH92AabXrFM5sGHH3dIZgk
	BOVMPpplkmchhlfU02NZsycWpZJUvVI6U5uuwJSL/6/k2KC2sOZacP/KGqNjknyIGsYDvlclyWl
	b1OysR7Ng0AdSqDfB+h+M006XE4HVKGj4D9N+SMpMZHMpGflm2L0Ngf1vrIBWKBZMFi/ogNjdDp
	2PuWqSQntvPcbB5+ACbnvrTwidbFASysMJtSeoi0KommCTx0Lf1wcd/c6loUSKytQY9abYVTsvn
	kVr0NWuWUHA44tSm/59fsYos2L/0BJzIVQC/FMlPP0fVsp2BIDD2l8eqxPiM/2PTAiSPKjlAJZk
	zT9afiLfmyae4J7zYp5oDqcCO9xKEcbCmE91lySRNDLBNmlbWtpx/sbCgXcxkUM=
X-Received: by 2002:a05:600c:8b10:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bc0ed294d9mr111775005e9.22.1796905361434;
        Thu, 10 Dec 2026 04:22:41 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551dasm60943505e9.1.2026.12.10.04.22.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:22:41 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Date: Thu, 10 Dec 2026 14:22:27 +0200
Subject: [PATCH v4 1/2] mm/page_alloc: add cma_pageblocks handles
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-kho-runtime-disable-v4-1-1cd6fb99a347@scylladb.com>
References: <20261210-kho-runtime-disable-v4-0-1cd6fb99a347@scylladb.com>
In-Reply-To: <20261210-kho-runtime-disable-v4-0-1cd6fb99a347@scylladb.com>
To: linux-mm@kvack.org, kexec@lists.infradead.org, 
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Avi Kivity <avi@scylladb.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796905356; l=11122;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=LzDi/AX2pKtKMvKSfbDNOTH2dsMf/cVC8v4aKkNjYak=;
 b=5L7Z4xv2pzEVNEqm5gHhdKF6DVsVw1ld6QEOt1qEqtF/cf2G3/tlmsMgcQEuhUTRvU4FIVsTX
 L/CauQTbmE3BErlYzd7CRmc1DWN+iFTwF2zvI0UbscC/X+w/mBoALcd
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_042243_496587_6851CC11 
X-CRM114-Status: GOOD (  32.11  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Avi Kivity <avi@scylladb.com>

KHO hands its bootmem areas to the page allocator as MIGRATE_CMA
pageblocks, so that they only ever hold movable allocations. It frees them
with init_cma_reserved_pageblock() and accounts them in totalcma_pages
itself; after a KHO boot, where the memory map is initialized with these
pageblocks already MIGRATE_CMA, it walks them to account them in
zone->cma_pages and totalcma_pages. There is no way to give the memory
back to general use when kexec handover is not needed.

Add struct cma_pageblocks, a handle to such a range that is set up and
torn down by the page allocator:

- cma_pageblocks_init_reserved() frees a memblock-reserved range as
  MIGRATE_CMA and accounts it.
- cma_pageblocks_claim() accounts a range whose pageblocks were made
  MIGRATE_CMA when the memory map was initialized.
- cma_pageblocks_release() converts the pageblocks back to
  MIGRATE_MOVABLE and undoes the accounting. Free pages are moved to the
  movable free lists; allocated pages stay in place and are freed as
  movable later.

Both take a MAX_ORDER_NR_PAGES aligned range and leave its pageblocks
that belong to CMA areas managed by mm/cma.c to mm/cma.c: after a KHO
boot, CMA areas reserved at boot can end up inside the bootmem areas.

Free buddies can span several pageblocks up to MAX_PAGE_ORDER, so a
range is released in MAX_PAGE_ORDER chunks, each converted under a
single hold of zone->lock. Which chunks can be released is decided when
the handle is created: those that lie within a single zone and do not
intersect a CMA area. Other chunks stay MIGRATE_CMA and accounted. On
release, offline chunks are skipped and memory hotplug is held off.
Isolated pageblocks only get their migratetype updated: their free pages
sit on the isolate free list and are moved to the new migratetype on
unisolation.

zone->cma_pages could only change during boot so far. Update it with
WRITE_ONCE() and have auto_movable_stats_account_zone() read it once.

Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 mm/memory_hotplug.c |   9 ++-
 mm/mm_init.h        |   7 ++
 mm/page_alloc.c     | 195 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 208 insertions(+), 3 deletions(-)

diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index b9f02bc6ed0d2..83266da20bd77 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -788,14 +788,17 @@ static void auto_movable_stats_account_zone(struct auto_movable_stats *stats,
 	} else {
 		stats->kernel_early_pages += zone->present_early_pages;
 #ifdef CONFIG_CMA
 		/*
 		 * CMA pages (never on hotplugged memory) behave like
-		 * ZONE_MOVABLE.
+		 * ZONE_MOVABLE. They can be released concurrently by
+		 * release_cma_pageblocks(), so read them only once.
 		 */
-		stats->movable_pages += zone->cma_pages;
-		stats->kernel_early_pages -= zone->cma_pages;
+		unsigned long cma_pages = READ_ONCE(zone->cma_pages);
+
+		stats->movable_pages += cma_pages;
+		stats->kernel_early_pages -= cma_pages;
 #endif /* CONFIG_CMA */
 	}
 }
 struct auto_movable_group_stats {
 	unsigned long movable_pages;
diff --git a/mm/mm_init.h b/mm/mm_init.h
index 0034e37dbabd6..8bd65532d6627 100644
--- a/mm/mm_init.h
+++ b/mm/mm_init.h
@@ -40,10 +40,17 @@ struct zone *pfn_to_zone(unsigned long pfn, int nid);
 void init_cma_reserved_pageblock(struct page *page);
 #endif
 
 #ifdef CONFIG_CMA
 void init_cma_pageblock(struct page *page);
+
+struct cma_pageblocks;
+struct cma_pageblocks *cma_pageblocks_init_reserved(unsigned long start_pfn,
+						   unsigned long nr_pages);
+struct cma_pageblocks *cma_pageblocks_claim(unsigned long start_pfn,
+					    unsigned long nr_pages);
+unsigned long cma_pageblocks_release(struct cma_pageblocks *cpb);
 #else
 static inline void init_cma_pageblock(struct page *page)
 {
 }
 #endif
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c913c..84d4ef1549fb0 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -31,10 +31,11 @@
 #include <linux/sysctl.h>
 #include <linux/cpu.h>
 #include <linux/cpuset.h>
 #include <linux/folio_batch.h>
 #include <linux/memory_hotplug.h>
+#include <linux/cma.h>
 #include <linux/nodemask.h>
 #include <linux/vmstat.h>
 #include <linux/fault-inject.h>
 #include <linux/compaction.h>
 #include <linux/crash_dump.h>
@@ -2050,10 +2051,204 @@ static int move_freepages_block(struct zone *zone, struct page *page,
 
 	return res;
 
 }
 
+#ifdef CONFIG_CMA
+/*
+ * A range of MIGRATE_CMA pageblocks that only ever holds movable
+ * allocations, set up at boot and owned by the page allocator.
+ *
+ * Pageblocks of the range that belong to CMA areas managed by mm/cma.c are
+ * left to mm/cma.c. Free buddies can span several pageblocks up to
+ * MAX_PAGE_ORDER, so the range is released in MAX_PAGE_ORDER chunks;
+ * @releasable records the chunks that lie within a single zone and do not
+ * intersect a CMA area.
+ */
+struct cma_pageblocks {
+	unsigned long start_pfn;
+	unsigned long nr_chunks;
+	unsigned long releasable[];
+};
+
+struct cma_pfn_range {
+	unsigned long pfn;
+	unsigned long nr_pages;
+};
+
+static int __init cma_area_intersects(struct cma *cma, void *data)
+{
+	struct cma_pfn_range *range = data;
+
+	return cma_intersects(cma, PFN_PHYS(range->pfn),
+			      PFN_PHYS(range->pfn + range->nr_pages) - 1);
+}
+
+static bool __init cma_areas_intersect(unsigned long pfn,
+				       unsigned long nr_pages)
+{
+	struct cma_pfn_range range = { .pfn = pfn, .nr_pages = nr_pages };
+
+	return cma_for_each_area(cma_area_intersects, &range);
+}
+
+static struct cma_pageblocks *__init cma_pageblocks_init(unsigned long start_pfn,
+							 unsigned long nr_pages,
+							 bool free)
+{
+	unsigned long i, pfn, nr_chunks = nr_pages / MAX_ORDER_NR_PAGES;
+	struct cma_pageblocks *cpb = NULL;
+
+	if (!WARN_ON_ONCE(!IS_ALIGNED(start_pfn | nr_pages, MAX_ORDER_NR_PAGES)))
+		cpb = kzalloc(struct_size(cpb, releasable,
+					  BITS_TO_LONGS(nr_chunks)),
+			      GFP_KERNEL);
+
+	for (pfn = start_pfn; pfn < start_pfn + nr_pages;
+	     pfn += pageblock_nr_pages) {
+		struct page *page = pfn_to_page(pfn);
+
+		/* Pageblocks of CMA areas are set up by mm/cma.c. */
+		if (cma_areas_intersect(pfn, pageblock_nr_pages))
+			continue;
+
+		if (free)
+			init_cma_reserved_pageblock(page);
+		else
+			page_zone(page)->cma_pages += pageblock_nr_pages;
+		totalcma_pages += pageblock_nr_pages;
+	}
+
+	if (!cpb)
+		return NULL;
+
+	cpb->start_pfn = start_pfn;
+	cpb->nr_chunks = nr_chunks;
+	for (i = 0; i < nr_chunks; i++) {
+		pfn = start_pfn + i * MAX_ORDER_NR_PAGES;
+		if (!pfn_range_intersects_zones(NUMA_NO_NODE, pfn,
+						MAX_ORDER_NR_PAGES) &&
+		    !cma_areas_intersect(pfn, MAX_ORDER_NR_PAGES))
+			__set_bit(i, cpb->releasable);
+	}
+	return cpb;
+}
+
+/**
+ * cma_pageblocks_init_reserved - hand reserved memory to the page allocator
+ *				  as MIGRATE_CMA
+ * @start_pfn: first pfn of the range, aligned to MAX_ORDER_NR_PAGES
+ * @nr_pages: size of the range, a multiple of MAX_ORDER_NR_PAGES
+ *
+ * Free a memblock-reserved range to the page allocator as MIGRATE_CMA, so
+ * that it only holds movable allocations, and account it in totalcma_pages.
+ *
+ * Return: a handle that can be passed to cma_pageblocks_release(), or NULL
+ * if the range was freed but cannot be released later.
+ */
+struct cma_pageblocks *__init cma_pageblocks_init_reserved(unsigned long start_pfn,
+							   unsigned long nr_pages)
+{
+	return cma_pageblocks_init(start_pfn, nr_pages, true);
+}
+
+/**
+ * cma_pageblocks_claim - take over MIGRATE_CMA pageblocks set up at boot
+ * @start_pfn: first pfn of the range, aligned to MAX_ORDER_NR_PAGES
+ * @nr_pages: size of the range, a multiple of MAX_ORDER_NR_PAGES
+ *
+ * Account a range whose pageblocks were made MIGRATE_CMA when the memory
+ * map was initialized in zone->cma_pages and totalcma_pages.
+ *
+ * Return: a handle that can be passed to cma_pageblocks_release(), or NULL
+ * if the range cannot be released later.
+ */
+struct cma_pageblocks *__init cma_pageblocks_claim(unsigned long start_pfn,
+						   unsigned long nr_pages)
+{
+	return cma_pageblocks_init(start_pfn, nr_pages, false);
+}
+
+/**
+ * cma_pageblocks_release - convert a range of MIGRATE_CMA pageblocks to
+ *			    MIGRATE_MOVABLE
+ * @cpb: handle returned by cma_pageblocks_init_reserved() or
+ *	 cma_pageblocks_claim(), freed by this function
+ *
+ * Give the pageblocks that were set up as MIGRATE_CMA back to the page
+ * allocator for general use. Free pages are moved to the movable free lists;
+ * allocated pages stay where they are and will be freed as movable.
+ * Pageblocks that are offline, or that could not be released safely when
+ * the range was set up, stay MIGRATE_CMA.
+ *
+ * Return: the number of pages converted.
+ */
+unsigned long cma_pageblocks_release(struct cma_pageblocks *cpb)
+{
+	unsigned long i, pfn, flags, released = 0;
+	int new_mt;
+
+	if (!cpb)
+		return 0;
+
+	get_online_mems();
+	/* Read under mem_hotplug_lock, which build_all_zonelists() runs under. */
+	new_mt = page_group_by_mobility_disabled ? MIGRATE_UNMOVABLE :
+						   MIGRATE_MOVABLE;
+
+	for_each_set_bit(i, cpb->releasable, cpb->nr_chunks) {
+		unsigned long chunk = cpb->start_pfn + i * MAX_ORDER_NR_PAGES;
+		/* A MAX_PAGE_ORDER chunk is never larger than a section. */
+		struct page *page = pfn_to_online_page(chunk);
+		struct zone *zone;
+
+		if (!page)
+			continue;
+
+		/*
+		 * Convert the whole chunk under a single hold of zone->lock,
+		 * so that no free buddy ever straddles pageblocks of
+		 * different migratetypes. The chunk lies within this zone.
+		 */
+		zone = page_zone(page);
+		spin_lock_irqsave(&zone->lock, flags);
+		for (pfn = chunk; pfn < chunk + MAX_ORDER_NR_PAGES;
+		     pfn += pageblock_nr_pages) {
+			page = pfn_to_page(pfn);
+
+			/* Re-onlined memory is not necessarily MIGRATE_CMA. */
+			if (__get_pfnblock_flags_mask(page, pfn,
+					PAGEBLOCK_MIGRATETYPE_MASK) != MIGRATE_CMA)
+				continue;
+
+			if (get_pageblock_isolate(page)) {
+				/*
+				 * Free pages sit on the isolate free list and
+				 * will be moved to the pageblock's (new)
+				 * migratetype on unisolation.
+				 */
+				__set_pfnblock_flags_mask(page, pfn, new_mt,
+						PAGEBLOCK_MIGRATETYPE_MASK);
+			} else if (WARN_ON_ONCE(move_freepages_block(zone, page,
+						MIGRATE_CMA, new_mt) < 0)) {
+				continue;
+			}
+			WRITE_ONCE(zone->cma_pages,
+				   zone->cma_pages - pageblock_nr_pages);
+			released += pageblock_nr_pages;
+		}
+		spin_unlock_irqrestore(&zone->lock, flags);
+		cond_resched();
+	}
+	put_online_mems();
+
+	WRITE_ONCE(totalcma_pages, totalcma_pages - released);
+	kfree(cpb);
+	return released;
+}
+#endif /* CONFIG_CMA */
+
 #ifdef CONFIG_MEMORY_ISOLATION
 /* Look for a buddy that straddles start_pfn */
 static unsigned long find_large_buddy(unsigned long start_pfn)
 {
 	/*

-- 
2.56.1


