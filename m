Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5D6606A32F
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 21:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VJ998hvI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFldowM2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d8ytlPGBBGD4JonOUHfZjIiOI5GgkUm/GPrlwqbs3aw=; b=VJ998hvIrSY2PHbzFGDkGSlhpy
	PFh+Zr6hmhtg+EdjUrxfSNglYLL4qbZCGzyZ0tde0z3L5d5xhT3x13b4l6HIVSWxWx8KPx9cI5u/X
	oX+hfj2q/BlIGzMWZhS6l+kqjXyPU5EFFc07D4EaJhoFy4g65bORvXAyg/e5kTW6Nt52k/xtH/daH
	TBmA88XL7ezk95IRE1X1ynO00ngCqJDZWP6KKa+twGxopTCBsdlN4v1G8wI4NcQDStDgtwbu/e/BC
	UZm2xylHt0HXYGccKmoGprAvAkthStC5YBTsVy0PxdY+2LuMLyVpYgixlmJJKrke75qPFwVTbDzWV
	wj3IoxpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagTH-00000007VM7-13Bf;
	Mon, 07 Dec 2026 21:42:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagTA-00000007VKB-1KCn
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 21:42:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D49DA41B1E;
	Mon,  7 Dec 2026 21:41:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBAC21F00936;
	Mon,  7 Dec 2026 21:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679719;
	bh=d8ytlPGBBGD4JonOUHfZjIiOI5GgkUm/GPrlwqbs3aw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YFldowM2peRkL03pxra0jDkK+bECXdhWFzx0ZhzQ+aUjADoDejpdYjYMn96gr+L7N
	 dYz1O/Rc4v60hUNfFhZGoH/rGJXNJN2GQHE91NWA9Iz46ztdjeKxc6Ek5GrXQiaKRQ
	 QeHJWfhjBvKqvJHEKqYhcNXolABMRUxLJe1tFEv4khW1ROyVWg/Ynk1mM+3Y5wJEnm
	 tEK1sdMcCkd2iJ3/+2+Kl6dwRNDulwrC0Ik/rncJJCpsvpGLX5Fz/hsVJ9WGCJFZ5H
	 XO8sI2TV5N/eOVuv/vBUZ8t/be2zU3iizeyXDs0cNhH7sTit7hM01voMXojy4c9S9V
	 nmXancKHTk91Q==
Message-ID: <sashiko-outbox-255196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/3] mm/cma: keep hugetlb_cma areas out of KHO
 bootmem
To: "Chris Down" <chris@chrisdown.name>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Michal Hocko" <mhocko@suse.com>, linux-mm@kvack.org, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Alexander
 Graf" <graf@amazon.com>, kexec@lists.infradead.org, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Frank van der Linden" <fvdl@google.com>, "Tarun
 Sahu" <tarunsahu@google.com>, "Samiullah Khawaja" <skhawaja@google.com>, "Suseendran
 Bhaskaran" <suseendranb@google.com>, "Changyuan Lyu" <changyuanl@google.com>, kernel-team@meta.com
In-Reply-To: <1551e5c9a0655c307015b88380590c8bdb86c891.1796592593.git.chris@chrisdown.name>
References: <cover.1796592593.git.chris@chrisdown.name>
 <1551e5c9a0655c307015b88380590c8bdb86c891.1796592593.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:41:58 +0000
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/cma: commit message misstates multi-range fallback KHO
  bootmem sizing
--

commit 2d3b8c2b0e4f4a50b4c9ea55ca0ddd36caaacd02
Author: Chris Down <chris@chrisdown.name>

mm/cma: keep hugetlb_cma areas out of KHO bootmem

This commit switches single-range allocations in
cma_declare_contiguous_multi() to memblock_phys_alloc_hugetlb() so
hugetlb_cma areas avoid KHO bootmem and are marked MEMBLOCK_RSRV_HUGETLB.

> The multi-range fallback is not changed, so its ranges are still sized
> as bootmem.

[Severity: Low]
Are the multi-range fallback ranges actually sized as KHO bootmem?

cma_declare_contiguous_multi() reserves fallback ranges with
memblock_reserve(), which passes flags =3D 0 instead of MEMBLOCK_RSRV_KERN.
KHO bootmem sizing in bootmem_size_update() only counts regions with
MEMBLOCK_RSRV_KERN via memblock_reserved_kern_size(), so those ranges are
already excluded from bootmem sizing.

What remains true is that the fallback can still allocate ranges from inside
KHO bootmem, as the new comment above cma_declare_contiguous_multi() notes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796592593.gi=
t.chris@chrisdown.name?part=3D3

