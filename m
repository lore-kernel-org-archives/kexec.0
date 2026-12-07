Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC90F606A333
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 21:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gOmeMNQJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDHAM04A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3ohnBWHYHjmND2K5/tyB1kqA3U5heQlFLA3M3cRBwlY=; b=gOmeMNQJByIOo31/fqd02jcBwO
	5uaJKYa1crYWxeEWSYQAHEfDVk0u5YVHjit5yocV985W13HN1xQWdhUKioQk8Fi8MQOFOI/kORj0z
	PbeUPdpwdc8oPC/yaQBgQ+2IboPPGDEnE0Q+XmYzK7t86b5NLAh3JMXAeUluLNxc1+MnOOsmbuUSt
	rwTpdfKUxcVHGilsI1Vz7eGj1HGrccdHE576izAJQ+gyElMayNkxepZoueLP2JqAglv6Fgf7DfpbO
	Ht67YBF4fZ7GTyvH1j6L88f9BBvCFhSXIDQdARwqh6z0/U9BKvcmzqsPVfkU3D263iqN+RjfyqXbe
	4grT+2bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagTH-00000007VN3-1fcQ;
	Mon, 07 Dec 2026 21:42:07 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagT8-00000007VK8-3oL6
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 21:42:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 973A8441F0;
	Mon,  7 Dec 2026 21:41:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A410E1F00936;
	Mon,  7 Dec 2026 21:41:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679718;
	bh=3ohnBWHYHjmND2K5/tyB1kqA3U5heQlFLA3M3cRBwlY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aDHAM04A7LJBuk2IVVJW4w2XBijvhmFAwFdXjtQVGsXVnD72Iugic2CaqQy4L29N/
	 mf0sk/5P8I6fQoPqBNzZ81mbWbiO/TPdfuTrF5xo0Iu+jCaufPddCUWtF+4g5evMZY
	 TKcfDHmqO9HqZ6/FP9tAbxjCeWgJGKlh1MQut+OkVaFfGD16t6bzj0MV/Bmwbtl34O
	 RSJEMriUCanD3MKvVDNG3Vkk/KN832rCZz02LJEMU2597pL+Q4tSZhR3j/UDqurrgg
	 OtWurEqLUbqI0qYw+NSh7jj6H4iKJQB5fPWsv6WxBLUTryFt0+iUMCv7nSO1hOUgJi
	 xaWchIn4Zi/Vw==
Message-ID: <sashiko-outbox-255195@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/3] memblock: add memblock_phys_alloc_hugetlb()
To: "Chris Down" <chris@chrisdown.name>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Michal Hocko" <mhocko@suse.com>, linux-mm@kvack.org, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Alexander
 Graf" <graf@amazon.com>, kexec@lists.infradead.org, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Frank van der Linden" <fvdl@google.com>, "Tarun
 Sahu" <tarunsahu@google.com>, "Samiullah Khawaja" <skhawaja@google.com>, "Suseendran
 Bhaskaran" <suseendranb@google.com>, "Changyuan Lyu" <changyuanl@google.com>, kernel-team@meta.com
In-Reply-To: <34cde057de08e05f40a6b0e52e859d33e35f4595.1796592593.git.chris@chrisdown.name>
References: <cover.1796592593.git.chris@chrisdown.name>
 <34cde057de08e05f40a6b0e52e859d33e35f4595.1796592593.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:41:57 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] memblock: linear align-stepped KHO retry in
  memblock_phys_alloc_hugetlb()
--

commit 6996f8f3c17715435a63547c318a50c15c14d90d
Author: Chris Down <chris@chrisdown.name>

memblock: add memblock_phys_alloc_hugetlb()

This commit extracts the HugeTLB bootmem allocation logic into
memblock_phys_alloc_hugetlb() with explicit alignment and address range
parameters, and turns memblock_alloc_hugetlb() into a wrapper around it.
It also changes the KHO bootmem overlap retry to step by align instead of
size.

> diff --git a/mm/memblock.c b/mm/memblock.c
> index d81f2074e16e5..06636d2a04831 100644
> --- a/mm/memblock.c
> +++ b/mm/memblock.c

[ ... ]

> @@ -1782,37 +1791,63 @@ void * __init memblock_alloc_hugetlb(phys_addr_t =
size, int nid, bool exact_nid)

[ ... ]

>  found:
>  	/*
>  	 * HugeTLB pages can be preserved with KHO and no preserved memory can
> -	 * be in bootmem. So retry if found address overlaps with bootmem.
> +	 * be in bootmem. So retry if found address overlaps with bootmem. The
> +	 * next candidate is @align away from this one.
>  	 *
>  	 * Bootmem areas are normally not very large, so this shouldn't take too
>  	 * many retries.
>  	 */
>  	if (kho_bootmem_overlap(addr, size)) {
>  		if (memblock_bottom_up())
> -			start =3D addr + size;
> +			start =3D addr + align;
>  		else
> -			end =3D addr;
> +			end =3D addr + size - align;
> =20
>  		goto retry;
>  	}

[Severity: Medium]
Can stepping by align on a KHO bootmem overlap trigger thousands of
memblock_find_in_range_node() rescans when size is much larger than align?

A candidate [addr, addr + size) continues to overlap a bootmem region
[bootmem_start, bootmem_end) until the entire window of length size slides
past it.  In bottom-up mode, that takes up to ceil((size + bootmem_size) /
align) retries even for a small bootmem region near the top of the window.

For hugetlb_cma, cma_alloc_mem() searches bottom-up from SZ_4G with size
covering the whole per-node CMA area (tens to hundreds of GiB) and align
as small as 32 MiB on arm64 4K without PUD section support, which can
result in over ten thousand full memblock rescans per node at boot.

Since kho_bootmem_overlap() already finds bootmem_start and bootmem_end,
returning them would let memblock_phys_alloc_hugetlb() jump straight to
start =3D bootmem_end (or end =3D bootmem_start top-down, bailing out if
bootmem_start <=3D max(start, PAGE_SIZE)), bounding retries to kho_bootmem_=
cnt.

Also, both the comment above and the commit message state that retries
scale with the overlap or bootmem size divided by align, whereas they
actually scale with (size + bootmem_size) / align.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796592593.gi=
t.chris@chrisdown.name?part=3D2

