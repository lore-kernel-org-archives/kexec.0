Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8EB6606A31D
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 20:07:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=owltEr08;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j/AlQgRk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9IF8lLtGzFGrsmsff7fha9SCprLngZM1TOzcuK4JaWo=; b=owltEr08yMur2K
	w7zp9rClZs4PyJU4smAVlmBlRg/vp2xsf4H+7Y/DTH+aSkPt74fzX4n9BP6LQBTF3HqgpLLftC070
	YZ8oTeGk5KBlzvFv+FjHvRKerpOI2wNPg3/dlnkDaQ6KhEmyu0maKfss/fDBAc4SYJYyNpZfPTiBB
	MzbpvEH19B/EbVBpgsrLVgMYSrCq89ZYkGCryUOwqpC8Y2T44aV8O0E5PtPmgSHMyH5Hh0nGtA0kF
	kBVr/ZMc9VnGj+KYKWNZavU5WZuutmCr7GJ5NKoNYUi/NsjJrswmZM22vhLDEYU82zr5FR/BlRyfZ
	9IKDMuAEuZwcuWYErxVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHlT-00000000KaZ-2Irn;
	Thu, 17 Dec 2026 20:07:47 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHlS-00000000KYu-1oYH
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 20:07:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D646A45F22;
	Thu, 17 Dec 2026 20:07:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB7331F000DA;
	Thu, 17 Dec 2026 20:07:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538065;
	bh=9IF8lLtGzFGrsmsff7fha9SCprLngZM1TOzcuK4JaWo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j/AlQgRkuXIRqQr2+uIpu8yFQPAPtrR/5yaUwbvkSWJaOqbUbmdGbnXZXUymdI+1t
	 s4WQLc8IuiosndAuLtRi2ZqsVTazX//U/nGWCDLyOp1fJZPWYkjdezWApSN7p6W02o
	 2Gz+OpGSsAyM5bDOjzkE149ZpjFJiZKLv6O9+hXtsjB/QNjg0/rXK9oOlMQlv2K3vZ
	 Lq4FZ47jdMP82l95gJWHuVHBur6LgvpKULdLCOvP30XD1U7+oigLJDxez8eOskTDY1
	 gYPrUV1khPeoH2EJ1YybE9j0tN/u380CsyFLAQTFhYG9UPWpbZjIai140bzVp5Z199
	 DjmKBYStj3xKw==
Message-ID: <sashiko-outbox-276134@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for 7.6 22/26] mm: skip rmap operations for
 non-rmappable folios/pages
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
 Huang" <ying.huang@linux.alibaba.com>, linux-mm@kvack.org, kexec@lists.infradead.org, dri-devel@lists.freedesktop.org, kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org, linux-cxl@vger.kernel.org, nvdimm@lists.linux.dev, dsterba@suse.cz
In-Reply-To: <20261216-add_pg_folio-v1-22-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <20261216-add_pg_folio-v1-22-ee31b3b253a3@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 20:07:43 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] mm: zero mapcount breaks folio_maybe_mapped_shared() and
  traps vDSO in NUMA
- [Medium] mm: folio_maybe_mapped_shared() returns false for shared
  non-rmappable folios
- [Medium] mm: skipping rmap breaks folio_mapped() check in
  unpoison_memory()
- [Low] mm: madvise_cold_or_pageout_pte_range() fails to skip
  non-rmappable folios
- [Low] mm: zap_present_folio_ptes() sets *force_flush when delay_rmap
  is false
--

commit 76053ca8cfb2151023bd5151984f2f6d6dc4872f
Author: Zi Yan <ziy@nvidia.com>

mm: skip rmap operations for non-rmappable folios/pages

This commit gates rmap add, dup, and remove calls on folio_test_rmappable()
so non-rmappable user-mapped folios no longer update mapcount, while keeping
refcount and RSS accounting unchanged.  It also falls back to PTEs in
do_set_pmd(), skips mlock/munlock for non-rmappable folios, returns false
from __folio_page_mapped_exclusively(), and updates the mapcount
documentation.

> diff --git a/include/linux/mm.h b/include/linux/mm.h
> index 33712dfffd373..7149d263f5324 100644
> --- a/include/linux/mm.h
> +++ b/include/linux/mm.h

[ ... ]

> @@ -2155,7 +2158,11 @@ static inline int folio_mapcount(const struct foli=
o *folio)
>   * folio_mapped - Is this folio mapped into userspace?
>   * @folio: The folio.
>   *
> - * Return: True if any page in this folio is referenced by user page tab=
les.
> + * User mappings of non-rmappable folios other than hugetlb folios are n=
ot
> + * tracked and this function returns false for them.
> + *
> + * Return: True if any page in this folio has a tracked mapping in user =
page
> + * tables.
>   */
>  static inline bool folio_mapped(const struct folio *folio)
>  {

[Severity: Medium]
Does returning false from folio_mapped() for non-rmappable folios break
the guard in mm/memory-failure.c:unpoison_memory()?

When tcp_zerocopy_receive() maps a non-rmappable RX page via
vm_insert_pages() and frees the skb, the user PTE holds the sole
remaining reference (folio_ref_count() =3D=3D 1).  If software-simulated
memory_failure() sets PG_hwpoison and exits because the non-LRU page is
not HWPoisonHandlable(), a later unpoison_memory() passes the
folio_ref_count() > 1 check and now bypasses folio_mapped().

unpoison_memory() then clears PG_hwpoison and drops the PTE's last
reference, freeing the page to the buddy allocator while it is still
mapped in user page tables.  That leads to a use-after-free and a
double free when the VMA is unmapped.  Any replacement check in
unpoison_memory() still needs to allow unpoisoning free buddy pages
marked PageHWPoisonTakenOff(), which also lack PG_folio.

[ ... ]

> diff --git a/mm/memory.c b/mm/memory.c
> index 225e0335685e0..e4ee75f6dd5d8 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c

[ ... ]

> @@ -1761,7 +1763,7 @@ static __always_inline void zap_present_folio_ptes(=
struct mmu_gather *tlb,
>  		if (pte_dirty(ptent)) {
>  			folio_mark_dirty(folio);
>  			if (tlb_can_delay_rmap()) {
> -				delay_rmap =3D true;
> +				delay_rmap =3D folio_test_rmappable(folio);
>  				*force_flush =3D true;
>  			}
>  		}

[Severity: Low]
Should *force_flush =3D true also be gated on folio_test_rmappable(folio)?

Leaving *force_flush set when delay_rmap is false causes zap_pte_range()
to run a synchronous tlb_flush_mmu_tlbonly() under ptl, call
tlb_flush_rmaps() as a no-op, and flush mmu_gather at every PMD boundary
for dirty non-rmappable mappings.  Checking
tlb_can_delay_rmap() && folio_test_rmappable(folio) avoids breaking
mmu_gather batching.

[ ... ]

> @@ -2548,7 +2550,8 @@ static int insert_page_into_pte_locked(struct vm_ar=
ea_struct *vma, pte_t *pte,
>  			pteval =3D maybe_mkwrite(pte_mkdirty(pteval), vma);
>  		}
>  		inc_mm_counter(vma->vm_mm, mm_counter_file(folio));
> -		folio_add_file_rmap_pte(folio, page, vma);
> +		if (folio_test_rmappable(folio))
> +			folio_add_file_rmap_pte(folio, page, vma);
>  	}
>  	set_pte_at(vma->vm_mm, addr, pte, pteval);
>  	return 0;

[Severity: Medium]
Does leaving folio_mapcount() at 0 cause folio_maybe_mapped_shared() to
return false for shared non-rmappable folios, regressing NUMA migration
syscalls?

vma_migratable() allows mappings created by remap_vmalloc_range() and
vm_insert_page(), so shared non-rmappable folios reach
mm/mempolicy.c:migrate_folio_add().  Instead of skipping them as shared,
migrate_folio_add() now calls folio_isolate_lru(), fails on the non-LRU
page, and increments nr_failed, causing mbind(MPOL_MF_STRICT |
MPOL_MF_MOVE) to fail with -EIO and migrate_pages() to report unmigrated
pages.

In mm/migrate.c:__add_folio_for_migration(), move_pages() without
MPOL_MF_MOVE_ALL also falls through to folio_isolate_lru() and reports
-EBUSY instead of -EACCES for shared non-rmappable folios including
[vdso].

[Severity: Low]
In mm/madvise.c:madvise_cold_or_pageout_pte_range(), does
folio_maybe_mapped_shared() returning false now send shared
non-rmappable compound folios into split_folio()?

For a partial-range MADV_COLD or MADV_PAGEOUT on a shared VM_MIXEDMAP
VMA backed by high-order __GFP_COMP pages (such as an af_packet ring
buffer), madvise_cold_or_pageout_pte_range() drops ptl and calls
split_folio() before checking folio_test_lru().  folio_check_splittable()
rejects the folio with -EBUSY, which falsely increments
THP_SPLIT_PAGE_FAILED and MTHP_STAT_SPLIT_FAILED in __folio_split().

[ ... ]

> @@ -5932,7 +5942,7 @@ void set_pte_range(struct vm_fault *vmf, struct fol=
io *folio,
>  			flush_tlb_page(vma, addr);
>  		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
>  		folio_add_lru_vma(folio, vma);
> -	} else {
> +	} else if (folio_test_rmappable(folio)) {
>  		folio_add_file_rmap_ptes(folio, page, nr, vma);
>  	}
>  	set_ptes(vma->vm_mm, addr, vmf->pte, entry, nr);

[Severity: Medium]
Can leaving folio_mapcount() at 0 cause automatic NUMA balancing to
repeatedly trap [vdso] with PROT_NONE faults?

[vdso] is a shared CoW special mapping whose pages from vdso_fault() are
non-rmappable and pass the VMA filters in task_numa_work().
mm/mempolicy.c:folio_can_map_prot_numa() previously skipped [vdso] via
vma_is_cow_mapping(vma) && folio_maybe_mapped_shared(folio), which now
evaluates to false.

As a result, change_prot_numa() marks [vdso] PTEs PROT_NONE on
multi-node systems whenever fewer than GUP_PIN_COUNTING_BIAS processes
map it.  Hot vDSO calls such as clock_gettime() then trap into
do_numa_page(), fail folio_isolate_lru(), record TNF_MIGRATE_FAIL, and
keep the VMA marked accessed so subsequent scan cycles re-trap it.
numa_migrate_check() also loses TNF_SHARED classification for VM_SHARED
non-rmappable VMAs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-add_pg_fol=
io-v1-0-ee31b3b253a3@nvidia.com?part=3D22

