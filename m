Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D05606A321
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 04:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4qwo3GeE;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VNEht9RJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:
	Content-Transfer-Encoding:Cc:Date:In-Reply-To:From:Subject:Mime-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LgtpfHHhIFbwzhMamil49XNpXfK1GQN1kunROjlsWw4=; b=4qwo3GeEX4Zi6V
	kzfSiN3MRj0wM4i4qo7fiboSPfkS23gOgJyDtAH+kZci2Wn2Gb79aEVhYzd6sbd//URBdNAd2gYbu
	WYfYaGx0+63iKO4Z9aMsnoKv12aovJ/AU0pga8GCi0og7GC1oGCp8d0oCbvwKG8CrHoti84sDTHkq
	3TKXdPxvqLeolW7E1csQR0aGcu72Gsk+JXYW45EdCOGUn+u5Q/eM8WeXqCYZeWbP3ZvE8tQ2B9hoB
	5sxu7EVTNhjYZEG4C6K2STC9gnW+HQi9raC4G/97Pv1KMHLdgfI/z/ox2Las2gLengyXlRI+SYIVy
	p0WFRxb+YsEZp6Rpx61w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe2ry-0000000Fewz-1ZpX;
	Thu, 17 Dec 2026 04:13:30 +0000
Received: from out-252.mta1.migadu.com ([2001:41d0:203:375::fc] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe2rv-0000000FewT-0qdU
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 04:13:29 +0000
X-Envelope-To: kexec@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=LgtpfHHhIFbwzhMamil49XNpXfK1GQN1kunROjlsWw4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797480804; v=1; x=1798085604;
 b=VNEht9RJVvSDxZpXJ9nTCORkwPighlRSqoYf1oEW7hsZQmm/yF7O45DMML+0z1qOu6/GUo3o
 4AEbYucT2/ksL2jXeHRFjb7lIL0KaiC3OA8RbVKLSpOX+bnWb7AtcU+az8YKcwpjf2N/+4M5Zvh
 u9ScctVvsW2D0EuXuF2GBvqk=
X-Envelope-To: kexec@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 931437447141a998;
	Thu, 17 Dec 2026 04:13:23 +0000
X-Mizu-Trace-ID: 931437447141a998
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH for 7.6 00/26] Use PG_folio to identify rmappable folios
 and their pages
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <4857F316-E9B3-406E-83AA-4A1155890D09@nvidia.com>
Date: Thu, 17 Dec 2026 12:12:45 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Hugh Dickins <hughd@google.com>,
 Oscar Salvador <osalvador@suse.de>,
 Alistair Popple <apopple@nvidia.com>,
 Balbir Singh <balbirs@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Barry Song <baohua@kernel.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Byungchul Park <byungchul@sk.com>,
 Dev Jain <dev.jain@arm.com>,
 Gregory Price <gourry@gourry.net>,
 Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Kiryl Shutsemau <kas@kernel.org>,
 Lance Yang <lance.yang@linux.dev>,
 Matthew Brost <matthew.brost@intel.com>,
 Nico Pache <nico.pache@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>,
 Rakie Kim <rakie.kim@sk.com>,
 Rik van Riel <riel@surriel.com>,
 Ryan Roberts <ryan.roberts@arm.com>,
 Usama Arif <usama.arif@linux.dev>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org,
 linux-btrfs@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org,
 kvm@vger.kernel.org,
 amd-gfx@lists.freedesktop.org,
 linux-cxl@vger.kernel.org,
 linux-fsdevel@vger.kernel.org,
 nvdimm@lists.linux.dev,
 linux-mips@vger.kernel.org,
 linux-sh@vger.kernel.org,
 linux-doc@vger.kernel.org,
 Phillip Lougher <phillip@squashfs.org.uk>,
 Pratyush Yadav <pratyush@kernel.org>,
 Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>,
 David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 Michael Ellerman <mpe@ellerman.id.au>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Dan Williams <djbw@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>,
 Jan Kara <jack@suse.cz>,
 Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Yoshinori Sato <ysato@users.sourceforge.jp>,
 Rich Felker <dalias@libc.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Pasha Tatashin <tatashin@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>
Content-Transfer-Encoding: quoted-printable
Message-Id: <D28F2AEA-B037-433B-9A2A-D189089805E0@linux.dev>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <0F796BAD-D4C2-4857-BCAE-B134D5E780BB@linux.dev>
 <4857F316-E9B3-406E-83AA-4A1155890D09@nvidia.com>
To: Zi Yan <ziy@nvidia.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_201327_474781_9C41BF4D 
X-CRM114-Status: GOOD (  23.03  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 17, 2026, at 12:03, Zi Yan <ziy@nvidia.com> wrote:
>=20
> On 16 Dec 2026, at 22:20, Muchun Song wrote:
>=20
>>> On Dec 17, 2026, at 04:02, Zi Yan <ziy@nvidia.com> wrote:
>>>=20
>>> This series uses the PG_folio page flag (reserved by commit =
b26c65bedbff4
>>=20
>> Hi Zi Yan,
>>=20
>> I'd like to understand the semantics of the PG_folio page flag, both
>> currently and in the future.
>>=20
>> Judging by its name, my impression is that it marks whether a page =
(or
>> a contiguous memory block) is part of a folio. I understand that's =
not
>> what it does today =E2=80=94 it seems more narrowly scoped. Is the =
intent that
>> it will become a general "this page belongs to a folio" marker in the
>> future, or will it remain a specialized flag for a specific subset of
>> folios?
>=20
> I want to clarify the definition of =E2=80=9Cfolio=E2=80=9D first. =
folio was added by
> willy to represent a chunk of memory managed as a whole (order-0 or
> compound pages), but as willy converted more and more struct page,
> we discovered that the initial definition of folio is too broad and
> wanted to limit it to only rmappable memory, i.e., anonymous memory
> and pagecache memory and give other kinds of folio different names.
> More details can be found at: =
https://kernelnewbies.org/MatthewWilcox/Memdescs.
>=20
> To answer your question, PG_folio is going to identify rmappable =
memory
> only. For other types of pages, we are planning to have different
> structs for them. For example, we already have struct slab and
> struct ptdesc, where the former can be a compound page. There will be
> more struct page types coming.

Thank you very much for sharing.

>=20
>>=20
>>> "mm/page-flags: remove PG_private") to identify pages belonging to
>>> non-hugetlb rmappable folios, and stops calling into rmap for =
user-mapped
>>> non-folio pages (e.g., driver buffers mapped via vm_insert*(),
>>> remap_vmalloc_range*(), or driver ->fault(), and vDSO).
>>>=20
>>> It is on top of mm-next-2026-12-16.
>>>=20
>>> It is almost the end of the year, but I would like to push this out, =
so
>>> that people are aware of the fundamental changes in MM.
>>>=20
>>> Happy New Year! :)
>>>=20
>>> Background and design
>>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>>=20
>>> User-mapped driver/kernel pages have no anon_vma or page-cache =
mapping for
>>> reverse-mapping walks; calling into rmap only maintains mapcount,
>>> NR_FILE_MAPPED, and per-folio mlock state while preventing enforcing
>>> rmappable-folio invariants in rmap (see the TODO in
>>> __folio_rmap_sanity_checks() in the base tree).
>>>=20
>>> For ordinary buddy-allocated folios, PG_folio is set at allocation =
time in
>>> page_rmappable_folio() on every page of a non-hugetlb rmappable =
folio
>>=20
>> This is really frustrating. HugeTLB is getting singled out for =
special
>> treatment again. I haven't looked deeply into the code =
implementation, so
>> I just wanted to ask: can't we really unify this?
>=20
> It is the other way around. HugeTLB has its own code path in rmap =
code,
> that is why it does not get PG_folio. HugeTLB even does not have
> PG_large_rmappable set in current code base, so a lot more effort will
> be required to bring PG_folio, which can be seen as PG_rmappable for
> any order, to hugetlb.
>=20
> There were discussions on removing hugetlb special code and merging =
hugetlb
> into core-mm, but none got into real code changes. Adding PG_folio

This is a wonderful vision.

> to hugetlb in current code base would add more !folio_test_hugetlb()
> checks in core-mm.

Again, this is really frustrating.

>=20
> Why do you want hugetlb to get PG_folio?

Just curious. Because as you said PG_folio is meant to rmappable memory, =
but
hugetlb is also rmappable.

Thanks.

>=20
>=20
> Best Regards,
> Yan, Zi



