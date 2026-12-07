Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEE2B606A689
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 15:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JbLhtYQN;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=SMCbEP3D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gGEj1W8/VULU+C3pxnrwXTGnmh2/ZRqvN9M7fIbCewg=; b=JbLhtYQNqFKd0r
	RNszgPxqUpWRCGSOC7uG8GhCp//Rsr2iWeZB2Sj200nNtkHn7yGI5DQc2hjcyUJC7gwBH2rDleTIL
	DudaMDGu1nsEcOWLb08szxKsP7gsWeYZ2a1+XENpwYHRlLkSaFyL38AFY6Bx06bVznGt0j5EgL2Q9
	bPfb83gZc0a8UpLjKp1+6o1RDHj1zZhGN/Lxb8bUdyrtocafnCU5ACnYYbKulaUNlcuTUA/AL5s0X
	/NBymjcpAv+TT3z03bPFQgl4wCGSSg9esoBHGqnr8LgphazdAqrN+wwjGvqQejOuaahsAd87A2mZE
	8j4Pgz3KOa7GMtES3sHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaalG-00000006EFM-1zIA;
	Mon, 07 Dec 2026 15:36:18 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaalD-00000006EDL-3ASI
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 15:36:17 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so39233745e9.1
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 07:36:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796657774; x=1797262574; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gGEj1W8/VULU+C3pxnrwXTGnmh2/ZRqvN9M7fIbCewg=;
        b=SMCbEP3Dk2od/Pp2lLCzt/zXHGH3dCSBYPEmtZWXoVTruuABYAXRy4WiRWkaYlV/XS
         hmXlyRyLjWZGiTOxYXJXm2QfNMI4yIDHUHqcDt2bS1sBpvY/FQDQMNtMHQCTVv4f6q+P
         3DtxmhEMffgxDpTzcbcRjRTo4EmR46z3lcgGwjc9SW9ELasBVfzgKsmGwdKBa3N33k/3
         u+93KJTTw0jyn6QBw7bNVpv+4u4MDbzfSnYUZGAYZQFwIZEMphc8uC3HtI76zkEw/6em
         oeq0iPoy62tVepL/r8bUTGWWeckxJt9rrifDGzo/xZ/ImiVi5CfdfOn79nptBku6xhVG
         El6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657774; x=1797262574;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gGEj1W8/VULU+C3pxnrwXTGnmh2/ZRqvN9M7fIbCewg=;
        b=D/qSGNLyxM0JXsb2lzOqQlFsXOdkQsalfOqcKhi0D/6gkjIkSbHcd8+bA1iU9NI0Rx
         c5T0OqoZsaENzzMqqYVh7XlHxhHyZL7hYPd2chIeSxAHm27QtCUHOA747Cf76IuG1sbz
         zEUkdnJkrfMTmAatt1fzOH3KYwwzQVIt/Q4yUAtNkenI1LOxgE+vHJ8rUrtuDvULjjZO
         6Y91mjqwuFquyK82HUKa/YoO7sTW7QfsdB9M5pAtBt+s1UeXpj+Ay2GmCNOzLVlMG6Mr
         4t274GBhWVJ2n8/ETvFi5R/QC//SGcY3N7+cu5XE6HhMGuMXpq1VVF02E0+TYpU9NXf5
         NTWQ==
X-Forwarded-Encrypted: i=1; AL+hErHVc9G9MWb2meqyifo31gTd/rDL4PmxWb6lJhIDa35c+oySkTxZEYfLo9V13VU7X+QHHx8EfQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8FE9jmO6Aek7/TSm+G5pS13W9qtQVKgb7tyIAA/+5KUVpG+EIm
	8nxcHdYRU3ZLMa0EAVHQ5BJe+EHZs7J57mqxyvK03JiMMHYpzUpIybHKa3/ixdi+qIBnKu/Tw15
	yARBE
X-Gm-Gg: AZFdTZcoHUwyoK3LZBjzGbJOI7VgUq22HmqPhowq3T99uz+pUusIuWIUtHXiN9q3XjF
	vqGJ41ILVdusP+M9VXOfuoPY6I/DvIKize/UNCiuJJZksrY4h9EL2WoyKHHwGDbLM3QrtyT/NcR
	SXRQcP9Eqw6EUPAqu4u89sqhTcopsXRUoIX3K22C6iPkpDodnCQxWivNIQrFzG8y6q0TelzlnRN
	DnNjernAdngdj+CkFX8i1OUHzzmwMlChQrSCazT52+kArGvF7zfEEv/YG2ta+isYEfPdbnNywZU
	KsqWZ/b8Q8vBnuHbr2Dxm1wz2qoTubxQyIg/s1MCWlt9zSI0zeWIt9/IuyBTO33DoN/eoZyEt/M
	w0Ecg1+8nB0qQIm28NB6RH4vcStxnaQVCeu/9B9ovO3OeBfx2wUvsoV9aC+1yakhq7Xjzy1NogQ
	0YFSowJcCHrZ3IlgWxVEMjOAR06PW+hrtttIf3Dk1Gn5Au3TzeOPZCZbwIYNhTT6Nx5/ZnNoTHK
	LJpKp1dW9AcI+MVeV53rYzNSCjkrD4JKmNwUazSyq2NJgaKFLK6vPHFAtbouT9IdY+yMVK3s3Pp
	eS+S0NFrTzqJiI4zyUVP+ycA74tm3Xtqs8cK/SlZCeHgNkAAwpGaxKpLaG/Huvg=
X-Received: by 2002:a05:600d:82d1:b0:4a1:c6f5:2450 with SMTP id 5b1f17b1804b1-4bbeb8c45a9mr264776735e9.17.1796657773629;
        Mon, 07 Dec 2026 07:36:13 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17ee1fbsm127814355e9.4.2026.12.07.07.36.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:36:13 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Date: Mon, 07 Dec 2026 17:35:51 +0200
Subject: [PATCH v2 1/2] mm/page_alloc: add release_cma_pageblocks()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-kho-runtime-disable-v2-1-6cd810c34767@scylladb.com>
References: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
In-Reply-To: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
To: linux-mm@kvack.org, kexec@lists.infradead.org, 
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Avi Kivity <avi@scylladb.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796657768; l=6400;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=GADHCxg27XDQgw3o1dsYirRq4ftOM9pfXP0nIb9CNrg=;
 b=LrfAVsva2NkqNps9ovrW6Szv5vpG6wU2nujmbltYd26T47yhxZ3kJSArHz+Mk2viNkTg5Niat
 YNm9E+3fjXLAugEuOFFf8d4R+0XLtycesiqSaTqzd4oCGz88H3jnihJ
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_073615_844750_E270A248 
X-CRM114-Status: GOOD (  21.77  )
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

Pageblocks handed to the page allocator with init_cma_reserved_pageblock()
stay MIGRATE_CMA forever. KHO uses this for its bootmem areas, so that they
only ever hold movable allocations, but it has no way to give that memory
back for general use when kexec handover is not needed.

Add release_cma_pageblocks() to convert a MAX_ORDER_NR_PAGES aligned range
of MIGRATE_CMA pageblocks back to MIGRATE_MOVABLE. Free pages are moved to
the movable free lists and zone->cma_pages is adjusted; allocated pages
stay in place and are freed as movable later.

Since free buddies can span several pageblocks, all pageblocks of a
MAX_PAGE_ORDER chunk that belong to a zone are converted under a single
hold of its zone->lock; buddies never straddle zones, so the lock is
switched when the zone changes. Isolated pageblocks only get their
migratetype updated: their free pages sit on the isolate free list and are
moved to the new migratetype on unisolation. Offline pageblocks and
pageblocks that straddle a zone boundary are skipped, and memory hotplug
is held off while converting.

zone->cma_pages could only change during boot so far. Update it with
WRITE_ONCE() and have auto_movable_stats_account_zone() read it once.

The range must not belong to a CMA area managed by mm/cma.c.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 mm/memory_hotplug.c |  9 ++++--
 mm/mm_init.h        |  1 +
 mm/page_alloc.c     | 85 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 92 insertions(+), 3 deletions(-)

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
index 0034e37dbabd6..685b9a271a5be 100644
--- a/mm/mm_init.h
+++ b/mm/mm_init.h
@@ -40,10 +40,11 @@ struct zone *pfn_to_zone(unsigned long pfn, int nid);
 void init_cma_reserved_pageblock(struct page *page);
 #endif
 
 #ifdef CONFIG_CMA
 void init_cma_pageblock(struct page *page);
+void release_cma_pageblocks(unsigned long start_pfn, unsigned long end_pfn);
 #else
 static inline void init_cma_pageblock(struct page *page)
 {
 }
 #endif
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c913c..c104a10416f9a 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -2050,10 +2050,95 @@ static int move_freepages_block(struct zone *zone, struct page *page,
 
 	return res;
 
 }
 
+#ifdef CONFIG_CMA
+/**
+ * release_cma_pageblocks - convert MIGRATE_CMA pageblocks to MIGRATE_MOVABLE
+ * @start_pfn: first pfn of the range, aligned to MAX_ORDER_NR_PAGES
+ * @end_pfn: end of the range (exclusive), aligned to MAX_ORDER_NR_PAGES
+ *
+ * Hand pageblocks set up with init_cma_reserved_pageblock() back to the
+ * page allocator for general use. Free pages are moved to the movable free
+ * lists; allocated pages stay where they are and will be freed as movable.
+ * Pageblocks that are not MIGRATE_CMA, not online, or that straddle a zone
+ * boundary are skipped.
+ *
+ * The range must not belong to a CMA area managed by mm/cma.c.
+ */
+void release_cma_pageblocks(unsigned long start_pfn, unsigned long end_pfn)
+{
+	unsigned long chunk, pfn, flags;
+	struct zone *zone = NULL;
+	int new_mt;
+
+	if (WARN_ON_ONCE(!IS_ALIGNED(start_pfn | end_pfn, MAX_ORDER_NR_PAGES)))
+		return;
+
+	get_online_mems();
+	/* Read under mem_hotplug_lock, which build_all_zonelists() runs under. */
+	new_mt = page_group_by_mobility_disabled ? MIGRATE_UNMOVABLE :
+						   MIGRATE_MOVABLE;
+	/*
+	 * Free buddies can span several pageblocks up to MAX_PAGE_ORDER, so
+	 * convert all pageblocks of a MAX_PAGE_ORDER chunk that belong to a
+	 * zone under a single hold of its zone->lock, to never expose a buddy
+	 * that straddles pageblocks of different migratetypes. Buddies never
+	 * straddle zones, so the lock can be switched when the zone changes.
+	 */
+	for (chunk = start_pfn; chunk < end_pfn; chunk += MAX_ORDER_NR_PAGES) {
+		for (pfn = chunk; pfn < chunk + MAX_ORDER_NR_PAGES;
+		     pfn += pageblock_nr_pages) {
+			struct page *page = pfn_to_online_page(pfn);
+
+			if (!page)
+				continue;
+
+			if (page_zone(page) != zone) {
+				if (zone)
+					spin_unlock_irqrestore(&zone->lock, flags);
+				zone = page_zone(page);
+				spin_lock_irqsave(&zone->lock, flags);
+			}
+
+			if (__get_pfnblock_flags_mask(page, pfn,
+					PAGEBLOCK_MIGRATETYPE_MASK) != MIGRATE_CMA)
+				continue;
+			/*
+			 * Only zone->lock of the pageblock's first page is held;
+			 * leave a pageblock that straddles into another zone as
+			 * it is, like move_freepages_block() would.
+			 */
+			if (!zone_spans_pfn(zone, pageblock_end_pfn(pfn) - 1))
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
+		}
+		if (zone) {
+			spin_unlock_irqrestore(&zone->lock, flags);
+			zone = NULL;
+		}
+		cond_resched();
+	}
+	put_online_mems();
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


