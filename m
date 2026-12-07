Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15840606A31C
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 21:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rv9y1jPi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9hHkcLa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y4b/snfVdMGgRsJ7xzFTOXUoF4YdgVPR4eOShFAS9UA=; b=Rv9y1jPid6LkBpRofUhmaCdXFo
	VFucjGocieQtK9Cn7UYgeDCTzA1frVrXFavYLB1bZ/PWNTUcb8Ma9h7Q6d7y01Uuufhm2XPXEBG4/
	mWc/PZ3ATFZRRe2/hlwhF7oTJhHB1E1gLjz//6DunZqa4cs1O+ffcLaMZMA9NUakb2EOURIFDKl/3
	1AUIJw7Lm7/DdXgZaKn0Osd7zrL4NgIIFcj8lWUWBgwAn++3FExT43GdPCe8AKC0/nTI1xgqkGCTw
	2YG1scQgQyELHkjRzOgkDisZGPjjf8R/lf1hTFFoTSuBuUmA9bAjH9M79DLXYLg7gB4b1g4KD8HNJ
	KQHbcAwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagTB-00000007VK1-0Oc0;
	Mon, 07 Dec 2026 21:42:01 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagT7-00000007VJk-2BDT
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 21:41:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4608240623;
	Mon,  7 Dec 2026 21:41:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59FE11F00936;
	Mon,  7 Dec 2026 21:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679717;
	bh=y4b/snfVdMGgRsJ7xzFTOXUoF4YdgVPR4eOShFAS9UA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S9hHkcLaXzRPSdibn/EjDlbn9e2RR0nb3yCslufkcpgGB3BW5yQCwSl5Vp+Lc8SSu
	 Mr4T/QcJUDFJ/AkbmrM9a3MxSQ7a3Qyii0pHx2PsEB17VclNd9wAI9BvpzwvajxUxi
	 NH4OEQts6xKI6N65O4adPNVmwkatLuqEf+6wAqfbCDz3WU9ZcZQahddBfuGWHFcqfx
	 NSLBAVMxL/uQxPsNEVQW35Bhh/G/XtNtzaAObcm0AqnCUc+XvXp15iuOX5yuQXuNib
	 IL4LAT9kcz413VoKpQv75gc/co2jsX5jQzbiAct/2/ejnKflODBDzlJ5E2vuseV9fj
	 ot+XjtJoGWx4A==
Message-ID: <sashiko-outbox-255194@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/3] mm/cma: honour memblock flags in multi-range
 search
To: "Chris Down" <chris@chrisdown.name>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Michal Hocko" <mhocko@suse.com>, linux-mm@kvack.org, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Alexander
 Graf" <graf@amazon.com>, kexec@lists.infradead.org, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Frank van der Linden" <fvdl@google.com>, "Tarun
 Sahu" <tarunsahu@google.com>, "Samiullah Khawaja" <skhawaja@google.com>, "Suseendran
 Bhaskaran" <suseendranb@google.com>, "Changyuan Lyu" <changyuanl@google.com>, kernel-team@meta.com
In-Reply-To: <d111263f759cdf0ecbe91347784ee3f862f798bd.1796592593.git.chris@chrisdown.name>
References: <cover.1796592593.git.chris@chrisdown.name>
 <d111263f759cdf0ecbe91347784ee3f862f798bd.1796592593.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:41:55 +0000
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm/cma: missing author Signed-off-by trailer in commit message
--

commit 6a5dee08a51370cbbc299a2e3375a657051a4ef8
Author: Suseendran Bhaskaran <suseendranb@google.com>

> mm/cma: honour memblock flags in multi-range search
>
> When single-range CMA allocation fails with -ENOMEM (for example, across
> a memory hole) and falls back to cma_find_free_range(), the search
> passes MEMBLOCK_NONE to for_each_free_mem_range() instead of
> choose_memblock_flags(). On KHO boots, hugetlb_cma_reserve() runs in
> mm_core_init_early() while kho_noprsrv_only is active and before
> kho_memory_init() reserves preserved pages in memblock.reserved, so
> ignoring choose_memblock_flags() can place multi-range CMA areas
> directly over KHO preserved memory.
>
> To fix this, honour the active memblock allocation flags so KHO
> preserved memory is skipped, excluding mirror-only filtering since
> free-range iteration does not fall back to non-mirrored RAM.
>
> Found by code inspection.
>
> Fixes: d59f43b57480 ("memblock: add support for scratch memory")
> [cdown: update changelog for pared down patch and reduce to flags]
>
> Signed-off-by: Chris Down <chris@chrisdown.name>

[Severity: High]
The commit is authored by Suseendran Bhaskaran, but the trailers omit the
author's Signed-off-by.  Should this include:

  Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>

before Chris Down's Signed-off-by to satisfy the Developer's Certificate of
Origin?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796592593.gi=
t.chris@chrisdown.name?part=3D1

