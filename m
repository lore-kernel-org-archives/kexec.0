Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2FB606A31F
	for <kexec@archiver.kernel.org>; Sun,  6 Dec 2026 14:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dK5l/SdQ;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=aTr0ZeIf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TtCJesDPqmyRev+EL7xIpeO1sm4DiBouuO55d840VKc=; b=dK5l/SdQoNXFHJ
	8AdN9v3NvMYibzazrCKcQ33QNVi74iZRIy6f4dpEpjlm+XBsKCc9MAkQW2QTJ0NmV8bQK1ip/bDDf
	zXThJdO98ngu38yJk7XrekwW07QKTKjOd3wAzQhDiJwTW49KBxcBLxyrCmeeI69ifMD1+tlPU1/UL
	HmpC9BiIOnlfThIzgByP1uGlcExjvAI1N/mvo3KSsi+j0zIOTcBolWaDvaPzct3zckZI+ITMYnpa7
	MSC0lYyeKTjxNT1OhJWRzEMbpBJe1z0+MUM8/h9CmbtQf2GwzCOkHYFOwyHRMQAuuRSVg/y+xVHxb
	w81LV/QN6v4NsD/ZZHOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaCqF-00000003dsT-1BBK;
	Sun, 06 Dec 2026 14:03:51 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaCqC-00000003drT-3Xh8
	for kexec@lists.infradead.org;
	Sun, 06 Dec 2026 14:03:50 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so18480425e9.0
        for <kexec@lists.infradead.org>; Sun, 06 Dec 2026 06:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796565827; x=1797170627; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TtCJesDPqmyRev+EL7xIpeO1sm4DiBouuO55d840VKc=;
        b=aTr0ZeIfvV/Z89WjgDv8+K6SU1v6EnWEWH+CnPt3rz6WQH1/xLeu43okbfxUrFRKrw
         R2OACwntfjTiByhokDAcEsRRJZH3vRsle/14doXqVl43NAj7ym3We69vdo6YD2aosAsC
         iY+6s88jYMHsgG8XQR10jc8DXgyVRdEKpGzZVaZZh5q24wprI7tRH3q+Gg3KqKFJAJ4G
         Z45X2q2oe5S1kov3CAb9BP0hiB9yzkfS3SeZmhDoOlIkluasp7SOgQU9fNud5VJs4MFJ
         Qx5zuoA3YJ+F+Tzxo8pKhnqjkaMRK1nx/YXEugaLWrB7/Y1lKxAculU94bGZySWGXNI4
         pj4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565827; x=1797170627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TtCJesDPqmyRev+EL7xIpeO1sm4DiBouuO55d840VKc=;
        b=k007+0OIYnY+LsIkQXmd+cZWfKkVvy3LAnvOJXkXixdSqNMdiVG2YsHDXOc1ps69ph
         gHUx5PM3AJoKNLaRbi5GginC3WRqD7w4XA4NwgsFExy0ESyt3tURxfhX0mQZAf4VSOdt
         1ZwKVCwex8c8a6S/jJlzmkXgmLnfv5pwwJgz8Zcr1Y/jM4uY+GYyy1vw6jDKzbTvlu7g
         OSKtaNisbzrfQrIx9OdNm9PlBtXy/w4Bh119a9/Bkje2jJwtpG7wvb95v9WNRCTQpwUU
         xRjvNTSjN9bP/ty3J0QRvMee8hb0Sk/tK9Ls3yLyUqkLNmGWOL6p47CHKVdgIXa+QE4G
         WbYQ==
X-Forwarded-Encrypted: i=1; AL+hErE/HXD08xM8jtL2KGEfQUXj7YsD2kVwG+26nahwv30Yv/SYGmcwuDyCesWpIqCdr57tFTchmA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9nPncr9V97iaJdmaYdXtq0cQ2Kgn1moMrXwoAGJJkKF1+Itose
	/9fuee8kosHHo013oJ6slzXlfqhSFt40BmFJJtFxmtqcYOSVX70IH4Xyd7aSGw/3VHE=
X-Gm-Gg: AZFdTZcbKL33aTQthmvuKrOxHpRMEB5TzhvwBqCvgUFdNxHjNPp2kxrmdcf8hnXs/KX
	qttDvlGDVB/9BTl1j2v9+UXx3ZWvYOyzM3Jr//EjMW6S2YUVPUfSa6DT3wbkkUgn2ysP+37o9bT
	+IwyZw09fjHOJpliE6He+rFYMj9YQcr6KdedKkDSzRtDGvSnQHwrXBbQHQhsagRMPKopcY0VhBM
	yiDF3hhGODdTk089AOPcHjfb//oajjT7J93p+9f/UswLDDPSe+S6b2EwYcm29TD6HN4cd5YDrdT
	+XCJiQP/nQ+Yg68K5dvmdSJg0jI+KYCF1+oJhj7Uhc6Ng6uS5h0ti7Ws4LuCSplVGRXUv/0hwsx
	Jll5StOIhK35qe4HoYdme8d/iDFW/9rrfJy+euLeixi+Axry6JrMS1HrwSOpbF6QzuNcaszK5Kg
	PeZroW8LD9fCQq3Ex7kH37nWt71qXx5voXS8W8eWLjoCvKBu6WdLQzmWbaUF3aqc9JjqzFvvrG+
	SzoNPphg7IAj4zMpTNeINTSDInKSCy1RHfTLaYlsRVORn6TpjmKEnqgmt36B+id2AYhgbaC/EmW
	QH5T1j1fB5Q6uEF//Rpovf/EoYENga3ab1CaPwb44wCYvLX/S0rb/VfT
X-Received: by 2002:a05:600d:82e5:b0:4bb:5c92:ce12 with SMTP id 5b1f17b1804b1-4bbeb8afe06mr154017245e9.17.1796565826997;
        Sun, 06 Dec 2026 06:03:46 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3a92:194b::285:a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792dasm319992815e9.5.2026.12.06.06.03.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:03:46 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-mm@kvack.org,
	kexec@lists.infradead.org,
	Alexander Graf <graf@amazon.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v1 1/2] mm/page_alloc: add release_cma_pageblocks()
Date: Sun,  6 Dec 2026 16:00:40 +0200
Message-ID: <20261206140340.169986-2-avi@lists.scylladb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206140340.169986-1-avi@lists.scylladb.com>
References: <20261206140340.169986-1-avi@lists.scylladb.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_060348_928625_484FE582 
X-CRM114-Status: GOOD (  15.56  )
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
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

Since free buddies can span several pageblocks, each MAX_PAGE_ORDER chunk
is converted under a single zone->lock hold. Isolated pageblocks only get
their migratetype updated: their free pages sit on the isolate free list
and are moved to the new migratetype on unisolation. Offline memory is
skipped, and memory hotplug is held off while converting.

The range must not belong to a CMA area managed by mm/cma.c.

Assisted-by: Claude:claude-opus-5-5
---
 mm/mm_init.h    |  1 +
 mm/page_alloc.c | 69 +++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 70 insertions(+)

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
index 2fef4092c913c..b3180af51d66f 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -2050,10 +2050,79 @@ static int move_freepages_block(struct zone *zone, struct page *page,
 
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
+ * Pageblocks that are not MIGRATE_CMA or not online are skipped.
+ *
+ * The range must not belong to a CMA area managed by mm/cma.c.
+ */
+void release_cma_pageblocks(unsigned long start_pfn, unsigned long end_pfn)
+{
+	int new_mt = page_group_by_mobility_disabled ? MIGRATE_UNMOVABLE :
+						       MIGRATE_MOVABLE;
+	unsigned long chunk, pfn;
+
+	if (WARN_ON_ONCE(!IS_ALIGNED(start_pfn | end_pfn, MAX_ORDER_NR_PAGES)))
+		return;
+
+	get_online_mems();
+	/*
+	 * Free buddies can span several pageblocks up to MAX_PAGE_ORDER, so
+	 * convert a whole MAX_PAGE_ORDER chunk under a single zone->lock
+	 * hold to never expose a buddy that straddles pageblocks of different
+	 * migratetypes.
+	 */
+	for (chunk = start_pfn; chunk < end_pfn; chunk += MAX_ORDER_NR_PAGES) {
+		struct page *page = pfn_to_online_page(chunk);
+		struct zone *zone;
+		unsigned long flags;
+
+		if (!page)
+			continue;
+
+		zone = page_zone(page);
+		spin_lock_irqsave(&zone->lock, flags);
+		for (pfn = chunk; pfn < chunk + MAX_ORDER_NR_PAGES;
+		     pfn += pageblock_nr_pages) {
+			page = pfn_to_page(pfn);
+
+			if (!zone_spans_pfn(zone, pfn) || page_zone(page) != zone)
+				continue;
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
+			} else {
+				move_freepages_block(zone, page, MIGRATE_CMA,
+						     new_mt);
+			}
+			zone->cma_pages -= pageblock_nr_pages;
+		}
+		spin_unlock_irqrestore(&zone->lock, flags);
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


