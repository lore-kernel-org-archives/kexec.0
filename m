Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC0F4606A32F
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 10:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mzUcFjY8;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=GDsL/pMn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+8+0fso1oIG2XiHmPdTXTVwyhqpe8AcsUcad2z5QSrY=; b=mzUcFjY8QgbX6P
	m2LO0H+1cch+VOkUlExt9nGCIPrhcYBkGmjDUs6AGzVGJJzxvRJqW2ob+tzDSRZut60I9xValIjb4
	7v7Uh9Z4iOliF7JeQx3OGzgAbBl14lvqylB00H1bfJ5beVes2oLOQ0NBnNcix0grAmSaZ7seoorlU
	qsnGtfrTTo4ttMV1zYbIiBt7AVyx+po2mHaHvAihiy38p7UD92YMTXBB2ECNlJ+xUFu2hFGIJ7eeA
	uuo+7Rt1k0kiMUGWCDeqFviyJRGw7Y7CN+6aMGnpo0FfdP41CoBwbnzTrEiXhfkOZzg3THe6TU/vw
	DQG7qp7JPcwneHKgJt7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbTZ-0000000EZtQ-2Zw5;
	Thu, 10 Dec 2026 10:34:13 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbTW-0000000EZrf-2gTo
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 10:34:12 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so1123605f8f.2
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 02:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796898848; x=1797503648; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+8+0fso1oIG2XiHmPdTXTVwyhqpe8AcsUcad2z5QSrY=;
        b=GDsL/pMnH3/mNuvGuya4daC6iorm/NFrr7alDcSvq8+C32LRv7PQt40Vk6sBmdW94n
         5Jcx88WvID0KvETXLd58LpIiZmGmKtXIS/d4FWq6QICEwLpKe/ePf8oluzbjXASjLDVV
         wzDLqMqSRxq34zWZjgkxUdfKLaMOMTw+mPvkSRykhSksdX62wFy4JWAEl3V8NYuGR9rL
         fcf2Qz8+W97bbHEHLI8LDPbsfALM7lDWg4b67aBSJzaiutD8ap8FQlxPZPdVmOWkvk+M
         WXC2+Z1Q3ayUGJo2mnjSwjNg4xTK4kuttdCFEyn+oyEce/R5mlZooRSqraesXjEG5S5f
         CXjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898848; x=1797503648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+8+0fso1oIG2XiHmPdTXTVwyhqpe8AcsUcad2z5QSrY=;
        b=YFVUo7oumR/KUqi+8/uThVRv+65cSQRxX7AaqVVQmJNxUYwxtocSDxB2aNdcGB8+PT
         XuK+4sNfdTahK4wSUI1YxLxjhM2HKDB/00rFBSRF3S5vjWomJoTtLJhnqHgCOz2xFxU1
         LixpcNMQnA5YY/4LIO31QOGJvxSciNVpLUYfjpc3jEZwO/dAUdeXW+LpnvlNFwrkEpUd
         xqp5XOp1heUfD5eXwARNouK4PfScDFMpJMzc6K3J6wY0JWarzCPzWkBNSIfgNKvcfnh0
         ToDWkhJlbGrfGIIK4GgGUCn8Mwk/T/IQsS8+vHLZimqCTOv95nPTMdc+3vPi+f8I7w0L
         7afQ==
X-Forwarded-Encrypted: i=1; AL+hErGwOQ/tdW5Z7seY3DQdJo7dgE9rCOtFz1A5cfjYpw0+LpL23ZT1dtwo38p9tkSopQ20+mHmnA==@lists.infradead.org
X-Gm-Message-State: AB4q+uH0UwvKWg+poe72azg/JD7T5vr4tWWpV29JLEf81UvuRrHcCOya
	vPmWEtq6rB3E7taf56wQHwhrYgTeR43ccU4aEy/0LFNcPganqvDz/jEG3PJ7Z4G0PlM=
X-Gm-Gg: AZFdTZcCDP1FMEcNaodQzOc/tUaS5WUCDeLB+QQd8vITJqvGatF//SURXr6GJCc7CFs
	Ml6N9HncxkVbXGIfSfz7KambAoF+C6Z6EyYAc8RwplJXYEgkqlvlzcm+mSm5UUbgrITkpIILgcC
	P8Hq7ZXS8Lvc7z/a2zCadkl/Ed6ySWbi/aQZePE4rfu1ob9o2xDPrHOvloR9H0VCSR1SqvEEI3R
	ZSawHqm0XYODAx3AvUO7RDgX4Z2yN/EEFZogORI2SdUlxdwc6SNiNGdBEtMJGyiyXTtfoFtTEM/
	BYvnqTXbgm1RxJhixdaNIK8eVRX+wlKm/YfJ4UhkBmcO0Gv4lDr4ZJkO4hSdqGGn6r/Fjp5Gmle
	H4woOSML4w7qi63NefvZGt3vOoYDf8rXQowm/4qESuy70ZzQrPMfiOSa6uUcoE18ukMO+5wRuVd
	u1zLRnYid2DT5l1KEXNK3jnv+q0X/Ah9B0qtzr2J7jJggNEpUZzY09y2F5noy6NRE40kEM0jMts
	S8K48UBxFQ/7895KDHrlWpmde9hJVHIU0CFKG7fjmQeXk/rSIMmbJjyKt2I7MxYeAd2PVoJL0OK
	W/wciDuGBsNgwEnWKbVCDwEeTyobD5gSgYpRxhaAKd9TYtXJYu+RXm4s2Rz23LA=
X-Received: by 2002:a05:6000:4310:b0:4a6:bc53:2466 with SMTP id ffacd0b85a97d-4e0487985demr9167340f8f.16.1796898848085;
        Thu, 10 Dec 2026 02:34:08 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm12300281f8f.44.2026.12.10.02.34.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:34:07 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Date: Thu, 10 Dec 2026 12:33:57 +0200
Subject: [PATCH v3 1/2] mm/page_alloc: add release_cma_pageblocks()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-kho-runtime-disable-v3-1-8ea70b1b94a6@scylladb.com>
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
In-Reply-To: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796898843; l=6730;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=XdweJgXpBJBd+i/cZ6oQOx3L1Wvm+ekJ5sYXFhjTBiw=;
 b=UyqHp9oX7m5tpCtcOCTAclIyJ4h3prA8Hxne9dyycPfmF2Joun2UwW+0pptsicUQwttK7/VVE
 SkDsBSqh8a5DOVNPo2gQ7VmL0sZMkTa0DrGCcWxy3AVpfrIh9WpwPqz
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_023410_739767_773C25B0 
X-CRM114-Status: GOOD (  23.87  )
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

The range must not belong to a CMA area managed by mm/cma.c. The number
of pages converted is returned, so that the caller can adjust
totalcma_pages, which it accounted the range in.

Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 mm/memory_hotplug.c |  9 ++++--
 mm/mm_init.h        |  2 ++
 mm/page_alloc.c     | 92 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 100 insertions(+), 3 deletions(-)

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
index 0034e37dbabd6..0be00150d261b 100644
--- a/mm/mm_init.h
+++ b/mm/mm_init.h
@@ -40,10 +40,12 @@ struct zone *pfn_to_zone(unsigned long pfn, int nid);
 void init_cma_reserved_pageblock(struct page *page);
 #endif
 
 #ifdef CONFIG_CMA
 void init_cma_pageblock(struct page *page);
+unsigned long release_cma_pageblocks(unsigned long start_pfn,
+				     unsigned long end_pfn);
 #else
 static inline void init_cma_pageblock(struct page *page)
 {
 }
 #endif
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c913c..c6a500a2dc198 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -2050,10 +2050,102 @@ static int move_freepages_block(struct zone *zone, struct page *page,
 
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
+ * The range must not belong to a CMA area managed by mm/cma.c. Adjusting
+ * totalcma_pages is left to the caller.
+ *
+ * Return: the number of pages whose pageblocks were converted.
+ */
+unsigned long release_cma_pageblocks(unsigned long start_pfn,
+				     unsigned long end_pfn)
+{
+	unsigned long chunk, pfn, flags, released = 0;
+	struct zone *zone = NULL;
+	int new_mt;
+
+	if (WARN_ON_ONCE(!IS_ALIGNED(start_pfn | end_pfn, MAX_ORDER_NR_PAGES)))
+		return 0;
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
+			released += pageblock_nr_pages;
+		}
+		if (zone) {
+			spin_unlock_irqrestore(&zone->lock, flags);
+			zone = NULL;
+		}
+		cond_resched();
+	}
+	put_online_mems();
+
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


