Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6345B606A31D
	for <kexec@archiver.kernel.org>; Fri, 11 Dec 2026 12:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wTw16chx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQWbBfqM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d7XAh4eTzIHYeXqGy9oOenRvQYnKiHNrCQ5u7Eu8OBo=; b=wTw16chxN0E/OW
	mEFtT9P6yP9cL30/ZIYB0TaiJzt2a9bk/V+4vVi8hNb2d6am60t9HyTtSfOTT/4nCz9DIYzvoEYs/
	dV8juNc0XgLygHF7WVHsjU+3d1EJyR/PE2x28f7rZNSvjfHd7w3DyK7EsSMRHydlwxhuyTy+21bv+
	3soKu6G2K7CY3oc5iUCbfi7ISQw361HR5vVgD7zWMoscfmmjORXxC5vOxM89IC2ezEKLgn+mr6fOF
	bsK3OvjMLCWN6NYYbFjZosnxcGQgOYrECYcOQZLs20iXmSI5TtpAD031VLujUWdSE/WG7pcV8P4vp
	E36iIl+KIhTiypJlAsDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzeT-00000000fS0-1pV7;
	Fri, 11 Dec 2026 12:23:05 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzeP-00000000fRl-1JBe
	for kexec@lists.infradead.org;
	Fri, 11 Dec 2026 12:23:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AAAF840386;
	Fri, 11 Dec 2026 12:23:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EF471F00A11;
	Fri, 11 Dec 2026 12:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991780;
	bh=d7XAh4eTzIHYeXqGy9oOenRvQYnKiHNrCQ5u7Eu8OBo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DQWbBfqMcMmZG19vVDh/dOisR3Lsl0s0yjsBWoMKupi9pqEeakbxdp9vE0tw/brJl
	 yrmwnJtjmrj6b4qmT+nI6OPhBsiVuvgOVAomFpQ8u6acQK/gp1wNqopYVz/t5issjU
	 vKNzS7b5Leb5d6kdQ0Xg7P93PgEHpZuEHQx3xhWslSOxLbv3sC+nlUmRaiYmzf4dk/
	 y15aOtBTixiPDNuZ7GqSWa3zxt2qjHKN+h8yKqncDt+upoobe0p/lgctL2Nu2Bsl2x
	 /LVwnEIBHWH6DXIrNwvVzZZnZZxP4VXv56gRpEByIMc835F2umLvBDhi8e0iKPayQL
	 46EM/hM8E64mA==
Message-ID: <sashiko-outbox-263373@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] mm/page_alloc: add cma_pageblocks handles
To: "Avi Kivity" <avi@lists.scylladb.com>, linux-mm@kvack.org, kexec@lists.infradead.org, "Alexander
 Graf" <graf@amazon.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Pasha Tatashin" <tatashin@kernel.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Oscar Salvador" <osalvador@suse.de>, linux-cxl@vger.kernel.org, "Avi
 Kivity" <avi@scylladb.com>
In-Reply-To: <20261210-kho-runtime-disable-v4-1-1cd6fb99a347@scylladb.com>
References: <20261210-kho-runtime-disable-v4-0-1cd6fb99a347@scylladb.com>
 <20261210-kho-runtime-disable-v4-1-1cd6fb99a347@scylladb.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 12:22:59 +0000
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
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] mm: unresolved maintainer objection to KHO-only core-mm CMA
  teardown
- [Low] mm: missing READ_ONCE() on concurrent zone->cma_pages and
  totalcma_pages reads
- [Low] mm: comment in auto_movable_stats_account_zone() names wrong
  release function
- [Low] mm: unsynchronized totalcma_pages accesses with
  cma_pageblocks_release()
--

commit 4adb0d695c9a595a3a75482f47be5c1dc6c45a75
Author: Avi Kivity <avi@scylladb.com>

mm/page_alloc: add cma_pageblocks handles

This commit introduces struct cma_pageblocks and helpers to set up, claim,
and later release MIGRATE_CMA pageblocks back to general use, along with
updating zone->cma_pages and totalcma_pages at runtime.

> diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
> index b9f02bc6ed0d2..83266da20bd77 100644
> --- a/mm/memory_hotplug.c
> +++ b/mm/memory_hotplug.c
> @@ -790,10 +790,13 @@ static void auto_movable_stats_account_zone(struct =
auto_movable_stats *stats,
>  #ifdef CONFIG_CMA
>  		/*
>  		 * CMA pages (never on hotplugged memory) behave like
> -		 * ZONE_MOVABLE.
> +		 * ZONE_MOVABLE. They can be released concurrently by
> +		 * release_cma_pageblocks(), so read them only once.
>  		 */
> -		stats->movable_pages +=3D zone->cma_pages;
> -		stats->kernel_early_pages -=3D zone->cma_pages;
> +		unsigned long cma_pages =3D READ_ONCE(zone->cma_pages);
> +
> +		stats->movable_pages +=3D cma_pages;
> +		stats->kernel_early_pages -=3D cma_pages;
>  #endif /* CONFIG_CMA */
>  	}
>  }

[Severity: Low]
This comment refers to release_cma_pageblocks(), which does not exist; the
function added in mm/page_alloc.c is named cma_pageblocks_release().

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 2fef4092c913c..84d4ef1549fb0 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c

[ ... ]

> @@ -2052,6 +2053,200 @@ static int move_freepages_block(struct zone *zone=
, struct page *page,
> =20
>  }
> =20
> +#ifdef CONFIG_CMA
> +/*
> + * A range of MIGRATE_CMA pageblocks that only ever holds movable
> + * allocations, set up at boot and owned by the page allocator.
> + *
> + * Pageblocks of the range that belong to CMA areas managed by mm/cma.c =
are
> + * left to mm/cma.c. Free buddies can span several pageblocks up to
> + * MAX_PAGE_ORDER, so the range is released in MAX_PAGE_ORDER chunks;
> + * @releasable records the chunks that lie within a single zone and do n=
ot
> + * intersect a CMA area.
> + */
> +struct cma_pageblocks {
> +	unsigned long start_pfn;
> +	unsigned long nr_chunks;
> +	unsigned long releasable[];
> +};

[Severity: Medium]
As reported by David Hildenbrand (Arm) on v3 [1], does this still add
KHO-specific runtime CMA pageblock teardown machinery to core-mm despite the
objection to core-mm changes for KHO?

Although v4 wraps the teardown in struct cma_pageblocks handles, it still
adds the pageblock conversion and runtime zone->cma_pages / totalcma_pages
mutation machinery to mm/page_alloc.c, mm/mm_init.h, and mm/memory_hotplug.=
c.

Even with commit "kho: allow disabling KHO at runtime",
kernel/liveupdate/kho_core.c remains the only caller in the tree, while
mm/cma.c continues to use init_cma_reserved_pageblock() directly.

[ ... ]

> +			WRITE_ONCE(zone->cma_pages,
> +				   zone->cma_pages - pageblock_nr_pages);
> +			released +=3D pageblock_nr_pages;
> +		}
> +		spin_unlock_irqrestore(&zone->lock, flags);
> +		cond_resched();
> +	}

[Severity: Low]
Can these runtime WRITE_ONCE() updates to zone->cma_pages and totalcma_pages
trigger data races with readers that still perform plain reads?

auto_movable_stats_account_zone() was updated to use READ_ONCE(), but
zone_cma_pages() in include/linux/mmzone.h still reads zone->cma_pages
directly, and meminfo_proc_show() and __show_mem() still read totalcma_pages
directly.

Running cma_pageblocks_release() concurrently with /proc/zoneinfo,
/proc/meminfo, or __show_mem() can trigger KCSAN data-race reports or load
tearing on those diagnostic counters.

> +	put_online_mems();
> +
> +	WRITE_ONCE(totalcma_pages, totalcma_pages - released);
> +	kfree(cpb);
> +	return released;
> +}

[Severity: Low]
Is this unlocked read-modify-write on totalcma_pages safe without documented
caller serialization or atomic updates?

WRITE_ONCE(totalcma_pages, totalcma_pages - released) runs outside zone->lo=
ck
and mem_hotplug_lock, so concurrent calls to cma_pageblocks_release() on
distinct handles can lose updates, and unmarked reads in meminfo_proc_show()
and __show_mem() race with the store.

The kernel-doc for cma_pageblocks_release() also omits that callers must
serialize calls and invoke it in sleepable context without mem_hotplug_lock.
Converting totalcma_pages to atomic_long_t, or pairing READ_ONCE() in reade=
rs
with a documented serialization contract, would avoid both issues.

[1] https://lore.kernel.org/r/13507f59-5ae7-4ea8-9fa8-c3bf3be0db73@kernel.o=
rg

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-kho-runtim=
e-disable-v4-0-1cd6fb99a347@scylladb.com?part=3D1

