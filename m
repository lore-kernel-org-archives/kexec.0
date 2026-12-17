Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B48606A33D
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 20:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mvgsxacY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mY+SiyN+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UkbApr7zb6aCXk1EI9VWoi4BITAIHkspAcIA1RVReq8=; b=mvgsxacYcMoHAp
	neALmGyS4se33hSLT2Bgd79QySk6E0Cji52admCtEGj2omR1+UaiZtoc1dRF7OovWAC0EcvX2QvAs
	XCXjSp/2kakXUuA5d/bK+Yg4yuw1M6YmCJywLdOS5Qjt1O5o+xRXzH8Qak+kpWuJI0OrRojqtkGhj
	ip96k2k3d/uRwg88+r3KEbrosEwp81NEwFW/Nv9OywvRrx2i1aQ2pXyerL+hO+EcGOivl38pJ13GT
	m86Y3qRBXdLE6/c056ucrCOtgwaHzgUOSaZfV2bteeoJJP/sPCC80HvvwTPGZlDeznb20+uDFYf+2
	FGI/rtQ7ATHESXWNUDEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHlL-00000000KTY-0Cgj;
	Thu, 17 Dec 2026 20:07:39 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHlF-00000000KTO-2ahN
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 20:07:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CE1B9605C4;
	Thu, 17 Dec 2026 20:07:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 209861F000D9;
	Thu, 17 Dec 2026 20:07:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538052;
	bh=UkbApr7zb6aCXk1EI9VWoi4BITAIHkspAcIA1RVReq8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mY+SiyN+LC/WXUGWoe10MF7f91mf+SSnPHfx6jnjWGp0pneVjiYB5ZfCPmJFhoQd9
	 cpSu3hyArcZxVqXqolTUzBSgb8D0aQ3jbZbLyxcnih0QmdUTQka4wpElxP64ncOM9v
	 /lnmX17r9AB/rx7FF9/RobOzDKFjxFiPNqdBePKs5jTwzDdd27oeBRTNJWsKpelp17
	 250hQ+8Ynsdj10Qk0PoCSjfs7FqzGAsv+nCTZVHdE1xIXGlfCVF6/3/qyCk61/cfGI
	 mBf7b7KrWj6aKcP01eAvamJvPJVr+8cZjUA4wXvV67W/diGw7ZznEIaViy/YGHXfjt
	 kark0oeV0nspg==
Message-ID: <sashiko-outbox-276117@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for 7.6 05/26] mm/memfd_luo: mark restored memfd folio
 rmappable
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
 Huang" <ying.huang@linux.alibaba.com>, linux-mm@kvack.org, kexec@lists.infradead.org, dri-devel@lists.freedesktop.org, kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org, linux-cxl@vger.kernel.org, nvdimm@lists.linux.dev, "Pratyush
 Yadav" <pratyush@kernel.org>, "Pasha Tatashin" <tatashin@kernel.org>, dsterba@suse.cz
In-Reply-To: <20261216-add_pg_folio-v1-5-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <20261216-add_pg_folio-v1-5-ee31b3b253a3@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 20:07:29 +0000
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
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/memfd_luo: call page_rmappable_folio() on unfrozen folio
--

commit cd077d435727e4964839ee786fded0cbf4cc16f6
Author: Zi Yan <ziy@nvidia.com>

mm/memfd_luo: mark restored memfd folio rmappable

This commit calls page_rmappable_folio() on folios restored by
kho_restore_folio() in memfd_luo_retrieve_folios() before inserting them in=
to
the shmem page cache.

> diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
> index 6b68220275ebe..52051dfb5d53e 100644
> --- a/mm/memfd_luo.c
> +++ b/mm/memfd_luo.c
> @@ -441,6 +441,7 @@ static int memfd_luo_retrieve_folios(struct file *fil=
e,
>  			err =3D -EIO;
>  			goto put_folios;
>  		}
> +		folio =3D page_rmappable_folio(&folio->page);

[Severity: Medium]
Can a concurrent PFN walker observe this folio before page_rmappable_folio()
finishes setting it up?

kho_restore_folio() calls kho_init_folio(), which sets the head page refcou=
nt
to 1 with relaxed set_page_count(page, 1).  Calling page_rmappable_folio()
afterwards leaves the folio unfrozen without a release barrier, breaking the
contract from commit "mm: mark folios rmappable before unfreezing them":

CPU0                                 CPU1
memfd_luo_retrieve_folios()
  kho_restore_folio()
    kho_init_folio()
      set_page_count(page, 1)
                                     __damon_get_folio()
                                       folio_try_get()  <-- missing flags
  page_rmappable_folio(&folio->page)

A speculative PFN walker such as __damon_get_folio() can acquire a reference
before PG_large_rmappable (and later PG_folio across subpages) is published.
Keeping the folio frozen until page_rmappable_folio_unfreeze() runs would
close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-add_pg_fol=
io-v1-0-ee31b3b253a3@nvidia.com?part=3D5

