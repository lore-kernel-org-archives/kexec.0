Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB55606A330
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 14:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2cOuW+kU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NR/Y6pOO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8VVFn653lvuTwDs8pk7iADrwx7/bNIb6s/ZjcuVMHlw=; b=2cOuW+kUZqpUNz5+Ky7oYakfIi
	fNVzyg1Taumxgdxrjy5sN3wZFt6OHmGnGChEDxrQxPDEkYSHKECdi85NS+Ds54sB9c9Ozg0q8p7pS
	xPTQ7J0Can/TcAYqUPJzHJ9ev8j8TaVMkXwMIeIVzuYh2xE3uwljXhFRpB/c5wxvWXIZseboYWeI+
	9lYe+JEDSVXSYhWS0vdsgmqASAJnp2et+3VEIw35Y5jNJG9A+O48h2opm1cdisQwkF/V4FkJfk5S+
	LEZ6HRVPwFvCaKQzacVlnlwt9mpyckciERYtWAfJuzqFipWweO7K+28wp6gOFazC28Bxs1A6bL+Cu
	sIGsaUAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZKc-00000005toq-41kh;
	Mon, 07 Dec 2026 14:04:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZKb-00000005to4-0ig4
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 14:04:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C353F43E8D;
	Mon,  7 Dec 2026 14:04:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 571A81F00936;
	Mon,  7 Dec 2026 14:04:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652280;
	bh=8VVFn653lvuTwDs8pk7iADrwx7/bNIb6s/ZjcuVMHlw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NR/Y6pOO/0tlFDvjZaKK63KIib0ZTImBpc+Lvdd1W6gBUqCk7ke5U1ghkJOYGWRaS
	 kk7IPFMXfuShQPuGgEm9KzatzzobY/MqgoyJxRzkA6+/N7s+EqodxESBpAeQ13upbs
	 3qaUIRhkSO6nEg7+/Q8/ZWElp76/LnQO6upWAsA22kpPdT2NmtoEZwDw4YoZrd+x+4
	 YG4aHA9EZKXY6BrkXI925I/QMzhzrnMvC9gW/LB0lx+rLtHiJCczs/83FpjGZ/wjz4
	 IrNEw4K89dVMA3ohnYBb1KIdA6PkzsS6yqW46cCPbEOHWDDLMgI7qqVHQba/0QeKCN
	 ALSfokz91RGNA==
Message-ID: <sashiko-outbox-254196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/2] kho: allow disabling KHO at runtime
To: "Avi Kivity" <avi@lists.scylladb.com>, linux-mm@kvack.org, kexec@lists.infradead.org, "Alexander
 Graf" <graf@amazon.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Mike Rapoport" <rppt@kernel.org>
Cc: "Avi Kivity" <avi@scylladb.com>
In-Reply-To: <20261206140340.169986-3-avi@lists.scylladb.com>
References: <20261206140340.169986-1-avi@lists.scylladb.com>
 <20261206140340.169986-3-avi@lists.scylladb.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:04:40 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] kho: missing Signed-off-by trailer in commit message
- [High] kho: kho_disable() underflows zone->cma_pages after KHO boot
- [High] kho: kho_disable() converts mm/cma.c CMA pageblocks inside
  kho_bootmem
- [Medium] mm: missing cond_resched() in release_cma_pageblocks() causes
  stalls on large RAM
- [Medium] kho: kho_disable() holds __kexec_lock across
  get_online_mems()
- [Medium] mm: release_cma_pageblocks() ignores move_freepages_block()
  error
- [Medium] mm: release_cma_pageblocks() skips pageblocks in second zone
  of chunk
- [Low] kho: unsynchronized kho_bootmem_cnt reads in debugfs show
  handlers
--

commit 05f153adfa6f51382918aca4886306407993499d
Author: Avi Kivity <avi@scylladb.com>

> kho: allow disabling KHO at runtime
>
> When KHO is enabled, its bootmem areas are released to the page allocator
> as MIGRATE_CMA, so only movable allocations can use them. This shrinks the
> memory available to unmovable kernel allocations, which hurts workloads
> that
> mlock() most of memory, even when kexec handover is never used.
>
> Add /sys/kernel/kho/enabled. Reading it reports whether KHO is enabled;
> writing 0 disables KHO and converts the bootmem areas to MIGRATE_MOVABLE
> with release_cma_pageblocks(). KHO cannot be enabled again afterwards,
> since unmovable allocations may now land in the former bootmem areas.
>
> Disabling is refused with -EBUSY while a kexec image is loaded, since its
> segments may live in bootmem with checksum verification skipped, and when
> live update is enabled, since it relies on KHO to carry its state. The
> kexec lock is held while disabling to serialize against kexec_file_load(),
> which consults kho_is_enabled() when placing segments and deciding whether
> to verify checksums.
>
> After disabling, kho_bootmem_cnt is cleared so the former bootmem areas
> are no longer special-cased by kho_bootmem_overlap(), e.g. for hotplugged
> memory or new preservations. kho_enable is no longer __ro_after_init and
> is accessed with READ_ONCE()/WRITE_ONCE().
>
> Assisted-by: Claude:claude-opus-5-5

[Severity: High]
This commit is missing a Signed-off-by trailer from the author.

> diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec=
_handover.c
> index 42c6609a1766a..0c215e29376d5 100644
> --- a/kernel/liveupdate/kexec_handover.c
> +++ b/kernel/liveupdate/kexec_handover.c

[ ... ]

> +static int kho_disable(void)
> +{
> +	unsigned int i, cnt;
> +	int err =3D 0;
> +
> +	/*
> +	 * Holding the kexec lock serializes against kexec_file_load(), which
> +	 * places segments into bootmem and skips checksum verification based
> +	 * on kho_is_enabled().
> +	 */
> +	if (!kexec_trylock())
> +		return -EBUSY;
> +
> +	if (!kho_enable)
> +		goto out_unlock;
> +
> +	/*
> +	 * A loaded image may have segments in bootmem and no checksums, and
> +	 * live update relies on KHO to carry its state over.
> +	 */
> +	if (kexec_image || liveupdate_enabled()) {
> +		err =3D -EBUSY;
> +		goto out_unlock;
> +	}
> +
> +	WRITE_ONCE(kho_enable, false);
> +
> +	/*
> +	 * Stop treating the former bootmem areas specially: preservations
> +	 * there are now allowed and hotplugged memory is not made CMA.
> +	 */
> +	cnt =3D kho_bootmem_cnt;
> +	WRITE_ONCE(kho_bootmem_cnt, 0);

[Severity: Low]
Can clearing kho_bootmem_cnt here race with the debugfs show handlers?

bootmem_phys_show() and bootmem_len_show() in
kernel/liveupdate/kexec_handover_debugfs.c read kho_bootmem_cnt on every
loop iteration without READ_ONCE() or __kexec_lock.  A concurrent read can
trigger a KCSAN data race and emit a truncated list if kho_bootmem_cnt
drops to 0 mid-loop; snapshotting it once with READ_ONCE() avoids both.

> +
> +	for (i =3D 0; i < cnt; i++) {
> +		unsigned long start =3D PHYS_PFN(kho_bootmem[i].addr);
> +		unsigned long end =3D start + PHYS_PFN(kho_bootmem[i].size);
> +
> +		release_cma_pageblocks(start, end);
> +	}

[Severity: High]
Does release_cma_pageblocks() underflow zone->cma_pages after a KHO boot?

On a KHO boot, kho_init() returns early and skips the
init_cma_reserved_pageblock() loop that increments zone->cma_pages on cold
boot.  Those pageblocks instead get MIGRATE_CMA via
pageblock_migratetype_init_range() -> init_pageblock_migratetype(), which
never updates zone->cma_pages.

When kho_disable() later calls release_cma_pageblocks(), it unconditionally
decrements zone->cma_pages for every MIGRATE_CMA pageblock it converts.
That wraps the unsigned counter (or steals from unrelated CMA areas) and
corrupts /proc/zoneinfo and auto_movable_stats_account_zone().

[Severity: High]
Can this convert mm/cma.c-managed CMA pageblocks that live inside
kho_bootmem on a KHO boot?

On a KHO boot, kho_populate() calls memblock_set_kho_noprsrv_only() early
in setup_arch(), forcing subsequent memblock allocations into kho_bootmem
until kho_discover_noprsrv() runs.  dma_contiguous_reserve() runs in that
window and allocates the default CMA region inside kho_bootmem, which
cma_init_reserved_areas() then activates for cma_alloc().

Passing every kho_bootmem range directly to release_cma_pageblocks()
converts those active mm/cma.c pageblocks to MIGRATE_MOVABLE, allowing
unmovable allocations into them and breaking cma_alloc() while leaving
cma_areas[] and totalcma_pages out of sync.

[Severity: Medium]
Can release_cma_pageblocks() drift zone->cma_pages when a bootmem pageblock
straddles a zone boundary?

kho_reserve_bootmem() does not avoid zone boundaries, and on arm64
arch_zone_limits_init() sets max_zone_pfns[ZONE_DMA] from firmware without
aligning to pageblock_nr_pages.  For a pageblock that starts in ZONE_DMA
and ends past zone_end_pfn(ZONE_DMA), prep_move_freepages_block() fails its
end-PFN check and move_freepages_block() returns -1 without converting the
pageblock, yet release_cma_pageblocks() ignores the return value:

mm/page_alloc.c:release_cma_pageblocks() {
	...
			} else {
				move_freepages_block(zone, page, MIGRATE_CMA,
						     new_mt);
			}
			zone->cma_pages -=3D pageblock_nr_pages;
	...
}

That leaves the pageblock permanently MIGRATE_CMA while still subtracting
pageblock_nr_pages from zone->cma_pages.

[Severity: Medium]
Does release_cma_pageblocks() silently skip pageblocks in the second zone
when a MAX_ORDER_NR_PAGES chunk crosses a zone boundary?

When a kho_bootmem chunk starts in ZONE_DMA and crosses a non-MAX_ORDER-
aligned boundary into ZONE_DMA32 (for example on 4K arm64 where
MAX_ORDER_NR_PAGES is 4 MiB and pageblock_nr_pages is 2 MiB),
release_cma_pageblocks() locks only the zone of the chunk's first page and
skips later pageblocks with page_zone(page) !=3D zone via continue instead =
of
switching zone locks.

Those skipped pageblocks remain MIGRATE_CMA permanently and keep the second
zone's cma_pages elevated, leaving part of the bootmem unreleased.

[Severity: Medium]
Can releasing large KHO bootmem areas stall the CPU without yielding?

On multi-terabyte machines, KHO bootmem can span tens to hundreds of GiB.
release_cma_pageblocks() walks every MAX_ORDER_NR_PAGES chunk acquiring
zone->lock and scanning allocated struct pages one by one in
__move_freepages_block() without calling cond_resched(), which can starve
concurrent page allocations and trigger soft lockup or RCU stall warnings
on CONFIG_PREEMPT_NONE/CONFIG_PREEMPT_VOLUNTARY kernels.

> +
> +	pr_info("disabled, released %u bootmem areas\n", cnt);
> +
> +out_unlock:
> +	kexec_unlock();
> +	return err;
> +}

[Severity: Medium]
Does holding __kexec_lock across release_cma_pageblocks() invert lock order
with mem_hotplug_lock?

release_cma_pageblocks() calls get_online_mems(), which blocks on
mem_hotplug_lock, while memory hotplug invokes crash_handle_hotplug_event()
-> kexec_trylock() under mem_hotplug_lock:

CPU0                              CPU1
online_pages()
  mem_hotplug_begin()
    /* holds mem_hotplug_lock */
                                  kho_disable()
                                    kexec_trylock()
                                      /* holds __kexec_lock */
                                    release_cma_pageblocks()
                                      get_online_mems()
                                        /* blocks on mem_hotplug_lock */
  memory_notify(MEM_ONLINE)
    crash_handle_hotplug_event()
      kexec_trylock()             <-- fails, skips elfcorehdr update

This does not deadlock because crash_handle_hotplug_event() uses trylock,
but it leaves the kdump elfcorehdr out of sync with system memory, and
holding __kexec_lock while blocked on mem_hotplug_lock or scanning bootmem
also widens the window where __crash_kexec() skips a crash dump on panic.
Releasing __kexec_lock right after clearing kho_enable and kho_bootmem_cnt
avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206140340.1699=
86-1-avi@lists.scylladb.com?part=3D2

