Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAFA9606A33A
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 20:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QqoVk1ON;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JietXSmN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x5L9da9SIMI/6/8iEnBX0nKy8hnHMvoZnHr6etu7zsY=; b=QqoVk1ONSgxPQf
	HtKZuvJ/ISR053/QuhbtLi6dPnVViueGTGSZaiWpttedPrvypyDIWT2tQn6pj8a/ZEqHlLyK0Uq8L
	ZLUx2hpZdLxGzaF5W7Tw6zqpumFJbqC0b2JjnZCLbdbhpmNVvD2Wjfw0K6U/GmxkZgFaM27+6ZHKn
	iUqS8Jb6L0K5B/txBLwvjqqzVc3kBFjOrSz9C74OXr+KlXXknvU84GyLy7u9+o+lmO/A4mXpRMnYE
	MbeieFbmf1EVNvctnPIM5g+CVlnF+3CR7/rlVmki4eqsJl/b3LUuEaG07qItLb6UCDUcvazeJBwmq
	SxoysrFX0HrpEKMWa/Xg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHlS-00000000KZ7-1dpo;
	Thu, 17 Dec 2026 20:07:46 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHlQ-00000000KWM-154M
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 20:07:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AC3F761CD4;
	Thu, 17 Dec 2026 20:07:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0C631F000E7;
	Thu, 17 Dec 2026 20:07:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538063;
	bh=x5L9da9SIMI/6/8iEnBX0nKy8hnHMvoZnHr6etu7zsY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JietXSmNKiHyygr9AJUdU5pX8Q0ollrf0B6XVP8+xVwhMKwesQtnoV8CzcEHo1oiC
	 BMbQPVnPSfx2nniN7xDdHW06A6Lz0FQxUfCT82bJW7FETQkE4ZZkwBmXRqB8AQt5PO
	 nooMAKXFxbvTiIaHeRezsRRKmZ6K7hVgLtdhXaXUyCXJ1x+qcq6HZDMoAYSBIaMbTe
	 rWX8FWCqyugl7RQ4EMJKkueyLdzRo/1cm9J5ldOcX95AgvG2vuSc8SZVPym+Qt4rGm
	 zEDjHbcuscK6x2tu7P59phOwwM+sd0xI2V1oYVq5jB7igX8X6UvWohYP3IjfLu+FvA
	 4kY8t+gNpANNg==
Message-ID: <sashiko-outbox-276132@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for 7.6 20/26] mips/mm: use folio_maybe_mapped() in
 aliasing D-cache helpers
To: "Zi Yan" <ziy@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Johannes Weiner" <hannes@cmpxchg.org>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Hugh
 Dickins" <hughd@google.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Alistair Popple" <apopple@nvidia.com>, "Balbir
 Singh" <balbirs@nvidia.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Barry
 Song" <baohua@kernel.org>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Byungchul
 Park" <byungchul@sk.com>, "Dev Jain" <dev.jain@arm.com>, "Gregory Price" <gourry@gourry.net>, "Harry
 Yoo" <harry@kernel.org>, "Jann Horn" <jannh@google.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Matthew
 Brost" <matthew.brost@intel.com>, "Nico Pache" <nico.pache@linux.dev>, "Pedro
 Falcato" <pfalcato@suse.de>, "Rakie Kim" <rakie.kim@sk.com>, "Rik van Riel" <riel@surriel.com>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Usama Arif" <usama.arif@linux.dev>, "Ying
 Huang" <ying.huang@linux.alibaba.com>, linux-mm@kvack.org, kexec@lists.infradead.org, dri-devel@lists.freedesktop.org, kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org, linux-cxl@vger.kernel.org, nvdimm@lists.linux.dev, "Thomas
 Bogendoerfer" <tsbogend@alpha.franken.de>, dsterba@suse.cz
In-Reply-To: <20261216-add_pg_folio-v1-20-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <20261216-add_pg_folio-v1-20-ee31b3b253a3@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 20:07:41 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mips/mm: unconditional flush_dcache_page() in
  copy_user_highpage()
- [Medium] mips/mm: folio_maybe_mapped() demotes zero pages to wired-TLB
  kmap_coherent()
--

commit c2973139b4fb6b6a9db3bfb7356b91e582286b3b
Author: Zi Yan <ziy@nvidia.com>

mips/mm: use folio_maybe_mapped() in aliasing D-cache helpers

This commit switches the MIPS aliasing D-cache helpers from
folio_mapped() to folio_maybe_mapped() to handle user-mapped pages
without PG_folio, and adds a flush_dcache_page() call in
copy_user_highpage() for untracked non-zero source pages.

> diff --git a/arch/mips/mm/c-r4k.c b/arch/mips/mm/c-r4k.c
> index d8aadd3dc057e..6eca9260bf4b8 100644
> --- a/arch/mips/mm/c-r4k.c
> +++ b/arch/mips/mm/c-r4k.c
> @@ -574,7 +574,7 @@ static inline void local_r4k_flush_cache_page(void *a=
rgs)
>  		 * another ASID than the current one.
>  		 */
>  		map_coherent =3D (cpu_has_dc_aliases &&
> -				folio_mapped(folio) &&
> +				folio_maybe_mapped(folio) &&
>  				!folio_test_dcache_dirty(folio));
>  		if (map_coherent)
>  			vaddr =3D kmap_coherent(page, addr);

[Severity: Medium]
Does switching to folio_maybe_mapped() force zero pages onto the slow
kmap_coherent() path?

empty_zero_page and huge_zero_folio have neither PG_folio nor PG_hugetlb
and keep PG_dcache_dirty clear, so folio_maybe_mapped() returns true for
them even though they are read-only and never dirtied via a user alias.

On a first write fault to a read-faulted zero page, wp_page_copy() calls
flush_cache_page(), which now runs kmap_coherent() and kunmap_coherent()
on remote CPUs (two IRQ-disable sections and two wired TLB writes)
instead of kmap_atomic().

The same regression affects copy_user_highpage() (which checks
is_zero_pfn() before flush_dcache_page() but not before kmap_coherent())
and copy_from_user_page().  Excluding zero pages before choosing
kmap_coherent() would keep them on the fast path.

[ ... ]

> diff --git a/arch/mips/mm/init.c b/arch/mips/mm/init.c
> index 352718e43f697..6fe5f893cd96c 100644
> --- a/arch/mips/mm/init.c
> +++ b/arch/mips/mm/init.c
> @@ -163,9 +163,19 @@ void copy_user_highpage(struct page *to, struct page=
 *from,
>  	struct folio *src =3D page_folio(from);
>  	void *vfrom, *vto;
> =20
> +	/*
> +	 * Untracked pages may have been written via their kernel alias and
> +	 * never mapped into userspace; flush the kernel alias before reading
> +	 * through kmap_coherent().
> +	 */
> +	if (cpu_has_dc_aliases && !folio_test_rmappable(src) &&
> +	    !folio_test_hugetlb(src) && !folio_test_dcache_dirty(src) &&
> +	    !is_zero_pfn(page_to_pfn(from)))
> +		flush_dcache_page(from);
> +
>  	vto =3D kmap_atomic(to);
>  	if (cpu_has_dc_aliases &&
> -	    folio_mapped(src) && !folio_test_dcache_dirty(src)) {
> +	    folio_maybe_mapped(src) && !folio_test_dcache_dirty(src)) {
>  		vfrom =3D kmap_coherent(from, vaddr);
>  		copy_page(vto, vfrom);
>  		kunmap_coherent();

[Severity: Medium]
Can this unconditional flush_dcache_page() trigger unnecessary full-page
flushes and broadcast SMP IPIs on CoW faults?

Because highmem_init() disables highmem whenever cpu_has_dc_aliases is
true, page_address(from) is always valid here, yet neither
flush_dcache_page(from) nor kmap_coherent(from, vaddr) checks
pages_do_alias((unsigned long)page_address(from), vaddr).

During a preemptible do_cow_fault() on an untracked page,
flush_dcache_page() reaches r4k_flush_data_cache_page() with
!in_atomic().  On non-CM SMP R4K systems this broadcasts synchronous IPIs
via r4k_on_each_cpu() and evicts the page right before copy_page().

Because __flush_dcache_folio_pages() leaves PG_dcache_dirty clear when
folio_flush_mapping() is NULL or mapped, every subsequent CoW fault on
the same shared page repeats the flush and broadcast IPI.  Guarding both
paths with pages_do_alias() would avoid this when the colours match.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-add_pg_fol=
io-v1-0-ee31b3b253a3@nvidia.com?part=3D20

