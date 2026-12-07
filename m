Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570CF606A69C
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 14:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=okZNSNpV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U2/FRSEG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YfFnX5jmblLQPjemBEnFCMerC8cOaOOblRunBB2rTsA=; b=okZNSNpVvFI4Xh6XACDZ1fKOfC
	Sur+A0rNmmOt8rUbuCjN9dA7aYAj6Sq9WWkkz1H1QHoN/nM4h1oVhHxxsSL2tPd14OWdB2gDsWKl8
	SQv7BzamIz5l2qoAd0M/eyExp/rpKjVmvVBqnqyUmjP3mUOX0lvMm1Ert/O0Y0nxXQE61uJuYyrkQ
	4qhGDbuB1f+i5cKHuUd5FqyOqTgQ56VW33s+zKvIaCYOoyHECPWtxsX/9WGGrqarM0A+v48rwLHLE
	mXLlcMsTDGmMlzzchPC3Hc9JGHluUdrZ45nH1V3pUP22V7Mm5yOaGh5dPhaVF8bW+iWBSWpytKF/1
	rUYzHX5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZKb-00000005toW-3kaW;
	Mon, 07 Dec 2026 14:04:41 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZKa-00000005tny-1aNV
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 14:04:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F207D44873;
	Mon,  7 Dec 2026 14:04:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C0121F00A07;
	Mon,  7 Dec 2026 14:04:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652279;
	bh=YfFnX5jmblLQPjemBEnFCMerC8cOaOOblRunBB2rTsA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U2/FRSEGocjavph1WwE1sdCyq2uzO6VLzEQ0UhbrotLjtEOJi9tg6a76P4jw+05G1
	 ccKFplAThB2syWWMGiuwv78oq6Vgf6ZX7K6fQyfkT74Z5hYME/LAOr8yin4czn5KfY
	 PjaNkR1Nhq3VU/cVK/x1iGEfJ1BnIT5wVRDQ2XkeXHeLmnrMEEdoqCn5dOJ08t0FOp
	 e21zjwq8TQYyHtHX8aFA8BmG6HT7GajcQRfw0sW8lLD4wi7/p38sBGFY4k/HEKMSnQ
	 LQHXaf6nZtStsV7KFjDI4aLYIegy2ZYLZfA46qPPejhz6GREQgPvd6rWbCRqqDJe9P
	 TX3Jm2RZmbRIg==
Message-ID: <sashiko-outbox-254195@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/2] mm/page_alloc: add release_cma_pageblocks()
To: "Avi Kivity" <avi@lists.scylladb.com>, linux-mm@kvack.org, kexec@lists.infradead.org, "Alexander
 Graf" <graf@amazon.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Mike Rapoport" <rppt@kernel.org>
Cc: "Avi Kivity" <avi@scylladb.com>
In-Reply-To: <20261206140340.169986-2-avi@lists.scylladb.com>
References: <20261206140340.169986-1-avi@lists.scylladb.com>
 <20261206140340.169986-2-avi@lists.scylladb.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:04:39 +0000
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] mm/page_alloc: missing Signed-off-by trailer in commit message
- [Medium] mm/page_alloc: unchecked sub-chunk PFNs and skipped zones in
  release_cma_pageblocks()
- [Medium] mm/page_alloc: unchecked move_freepages_block() error in
  release_cma_pageblocks()
- [Medium] mm/page_alloc: TOCTOU race on page_group_by_mobility_disabled
  in release_cma_pageblocks()
- [Medium] mm/page_alloc: missing cond_resched() in
  release_cma_pageblocks() loop
- [Medium] mm: data race on zone->cma_pages in release_cma_pageblocks()
--

commit 13ff591b3d20a43ca6f19682f4c819163916f16a
Author: Avi Kivity <avi@scylladb.com>

> mm/page_alloc: add release_cma_pageblocks()
>
> Pageblocks handed to the page allocator with init_cma_reserved_pageblock()
> stay MIGRATE_CMA forever. KHO uses this for its bootmem areas, so that th=
ey
> only ever hold movable allocations, but it has no way to give that memory
> back for general use when kexec handover is not needed.
>
> Add release_cma_pageblocks() to convert a MAX_ORDER_NR_PAGES aligned range
> of MIGRATE_CMA pageblocks back to MIGRATE_MOVABLE. Free pages are moved to
> the movable free lists and zone->cma_pages is adjusted; allocated pages
> stay in place and are freed as movable later.
>
> Since free buddies can span several pageblocks, each MAX_PAGE_ORDER chunk
> is converted under a single zone->lock hold. Isolated pageblocks only get
> their migratetype updated: their free pages sit on the isolate free list
> and are moved to the new migratetype on unisolation. Offline memory is
> skipped, and memory hotplug is held off while converting.
>
> The range must not belong to a CMA area managed by mm/cma.c.
>
> Assisted-by: Claude:claude-opus-5-5

[Severity: High]
The commit message is missing a Signed-off-by trailer.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 2fef4092c913c..b3180af51d66f 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c

[ ... ]

> +void release_cma_pageblocks(unsigned long start_pfn, unsigned long end_p=
fn)
> +{
> +	int new_mt =3D page_group_by_mobility_disabled ? MIGRATE_UNMOVABLE :
> +						       MIGRATE_MOVABLE;
> +	unsigned long chunk, pfn;
> +
> +	if (WARN_ON_ONCE(!IS_ALIGNED(start_pfn | end_pfn, MAX_ORDER_NR_PAGES)))
> +		return;
> +
> +	get_online_mems();

[Severity: Medium]
Can page_group_by_mobility_disabled change between reading it and taking
get_online_mems()?

At runtime, memory hotplug updates page_group_by_mobility_disabled in
build_all_zonelists() under mem_hotplug_begin().  If a concurrent hot-unplug
sets it to 1 before get_online_mems(), release_cma_pageblocks() continues
with a stale new_mt of MIGRATE_MOVABLE:

CPU0                                CPU1
release_cma_pageblocks()
  new_mt =3D MIGRATE_MOVABLE
                                    offline_pages()
                                      mem_hotplug_begin()
                                      build_all_zonelists()
                                        page_group_by_mobility_disabled =3D=
 1
                                      mem_hotplug_done()
  get_online_mems()
  move_freepages_block(..., new_mt)
    __move_freepages_block()        /* moves to free_list[MIGRATE_MOVABLE] =
*/
    set_pageblock_migratetype()     /* sets MIGRATE_UNMOVABLE <-- mismatch =
*/

Free buddies end up on free_list[MIGRATE_MOVABLE] while the pageblock is
marked MIGRATE_UNMOVABLE, violating freelist invariants and triggering
VM_WARN_ONCE() in __del_page_from_free_list().  In the isolated branch,
__set_pfnblock_flags_mask() also writes stale MIGRATE_MOVABLE.  Computing
new_mt after get_online_mems() closes the race.

[ ... ]

> +	for (chunk =3D start_pfn; chunk < end_pfn; chunk +=3D MAX_ORDER_NR_PAGE=
S) {
> +		struct page *page =3D pfn_to_online_page(chunk);
> +		struct zone *zone;
> +		unsigned long flags;
> +
> +		if (!page)
> +			continue;
> +
> +		zone =3D page_zone(page);
> +		spin_lock_irqsave(&zone->lock, flags);
> +		for (pfn =3D chunk; pfn < chunk + MAX_ORDER_NR_PAGES;
> +		     pfn +=3D pageblock_nr_pages) {
> +			page =3D pfn_to_page(pfn);
> +
> +			if (!zone_spans_pfn(zone, pfn) || page_zone(page) !=3D zone)
> +				continue;

[Severity: Medium]
Can calling pfn_to_page(pfn) without checking pfn_to_online_page(pfn) on
sub-chunk pageblocks fault or convert offline memory?

PAGES_PER_SUBSECTION and pageblock_nr_pages (2 MiB on 4 KiB kernels) are
smaller than MAX_ORDER_NR_PAGES (4 MiB+), so a chunk can span deactivated
subsections (section_deactivate()) or freed memmap holes
(free_unused_memmap()).  Since zone_spans_pfn() remains true across holes,
page_zone(pfn_to_page(pfn)) can fault on unmapped memmap or operate on
offline/ZONE_DEVICE pageblocks instead of skipping them.

Conversely, if pfn_to_online_page(chunk) returns NULL, the entire chunk is
skipped and any online MIGRATE_CMA pageblocks later in that chunk are left
unconverted.

Also, if a zone boundary falls within a chunk, page_zone(page) !=3D zone
silently skips the second zone's pageblocks instead of switching zone->lock
(which is safe because page_is_buddy() ensures free buddies never straddle
zones).

[ ... ]

> +			} else {
> +				move_freepages_block(zone, page, MIGRATE_CMA,
> +						     new_mt);
> +			}

[Severity: Medium]
Can move_freepages_block() fail here while zone->cma_pages is still
decremented below?

prep_move_freepages_block() checks both zone_spans_pfn(zone, start) and
zone_spans_pfn(zone, end - 1), returning -1 from move_freepages_block()
without moving free pages or updating the migratetype if a zone ends
partway through the pageblock.  Ignoring the return value leaves the
pageblock as MIGRATE_CMA while still subtracting pageblock_nr_pages from
zone->cma_pages, desynchronizing zone CMA accounting.

> +			zone->cma_pages -=3D pageblock_nr_pages;

[Severity: Medium]
Does this introduce a data race on zone->cma_pages with
auto_movable_stats_account_zone()?

Before this patch, zone->cma_pages was only written in __init functions.
auto_movable_stats_account_zone() is reached from valid_zones_show()
without locks and from memory_block_online() before mem_hotplug_begin(),
and reads zone->cma_pages twice without READ_ONCE() or zone->lock:

CPU0                              CPU1
release_cma_pageblocks()          valid_zones_show()
  get_online_mems()                 ...
  spin_lock_irqsave(&zone->lock)    auto_movable_stats_account_zone()
                                      stats->movable_pages +=3D zone->cma_p=
ages
  zone->cma_pages -=3D ...  <-- data race
                                      stats->kernel_early_pages -=3D
                                          zone->cma_pages

Reading two different decreasing values can double-count released pages in
both movable_pages and kernel_early_pages, skewing auto-movable zone
selection.  Updating zone->cma_pages with WRITE_ONCE() here and reading it
once with READ_ONCE() into a local variable in
auto_movable_stats_account_zone() avoids both the KCSAN race and the
inconsistent double read.

> +		}
> +		spin_unlock_irqrestore(&zone->lock, flags);
> +	}
> +	put_online_mems();

[Severity: Medium]
Should this loop call cond_resched() after releasing zone->lock?

release_cma_pageblocks() runs in sleepable context and can iterate over
multi-gigabyte KHO bootmem ranges, scanning struct pages in
move_freepages_block() under zone->lock on each chunk.  On
CONFIG_PREEMPT_NONE or CONFIG_PREEMPT_VOLUNTARY kernels, looping without a
reschedule point can monopolize the CPU and trigger soft lockups or RCU
stalls while holding mem_hotplug_lock for reading.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206140340.1699=
86-1-avi@lists.scylladb.com?part=3D1

