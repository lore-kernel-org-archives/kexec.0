Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD73606A31D
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 08:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cdAqokJu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i36Ry4gB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e88XFiuNRBBVjurykphTU8j5GrOsb65y86xbTY2X8v0=; b=cdAqokJuulc5AN
	vdmRWqTWzWnG9OJS3h4vclka7XQq57YspvClzfrhQvZDAofBzo3DWf/8jAwUF3lq2QexetXOWMjk7
	rTvyA6VUNafBkhIldO34c9QUJlu5I01qSXYQIElaD1s9f0V6HwiLFDWfXuG724GYp3w2re18jEB0n
	2bRsrZDBP7XVWISGtSmFrOyR1WxpDDhKmgSNDuZflcJ/UN4qEIfbvNgWwzy3DIKvTplQibQeRQbWc
	nZnqavzkAv4a+oozKprwmD4SziBrTQHD/CB75caJB5moiMDGWVE35k2KPQJJzrKaMwfPi2FpT4TWL
	4CJDi1YL0BqLZ2yixtFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ5g-0000000E5bt-3Yis;
	Thu, 10 Dec 2026 08:01:24 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ5f-0000000E5bl-0YPV
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 08:01:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9FF3044766;
	Thu, 10 Dec 2026 08:01:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32F2A1F00A04;
	Thu, 10 Dec 2026 08:01:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889682;
	bh=e88XFiuNRBBVjurykphTU8j5GrOsb65y86xbTY2X8v0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i36Ry4gBErwjFDgJziJKRGiVbUHmLAkISOMiAi0Hsu4S1wPAlGR7f5NTYcTzl3jU0
	 bVoj5KdvLcl31J7vh1ufePvTGmYqgwXjn1TNpd1WQuyPiben2rc9vQiFBQ26z5rVAU
	 dKLUox0rKApauSdYWPojgYpxbGm2xQzRJh3y28iQ6YrL4YqEh8UYxySY80q8IdFrz8
	 EnvupvIjcNgqLNV7hpbB8I0TJmfzUAHUIhHzgJHN3AyOaQEz+Aj6eD/ijtx6sGGm/9
	 a8/Dj1Q0/4WxAjM4YiTP+OjNgQl3HEtOQ53/adAYj4Dru9rrey7IvAW9MZnd8KzNyu
	 iezi/FGWC5+sQ==
Message-ID: <sashiko-outbox-260461@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/memfd_luo: avoid invoking OOM killer when migrating
 folios out of CMA
To: "Tarun Sahu" <tarunsahu@google.com>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Mike Rapoport" <rppt@kernel.org>
Cc: kexec@lists.infradead.org, chris@chrisdown.name
In-Reply-To: <20261210074617.442306-1-tarunsahu@google.com>
References: <20261210074617.442306-1-tarunsahu@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 08:01:21 +0000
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

> memfd_luo_migrate_folio() migrates existing folios out of ZONE_MOVABLE
> and MIGRATE_CMA (including KHO bootmem) before preservation using
> GFP_USER | __GFP_NOWARN.
>=20
> Because neither __GFP_RETRY_MAYFAIL nor __GFP_NORETRY is set, an order-0
> migration target allocation (including order-0 folios produced after
> splitting a large folio) can enter __alloc_pages_may_oom() and invoke
> the global OOM killer when non-CMA ZONE_NORMAL has no reclaimable pages
> left.
>=20
> Preservation is a recoverable control-plane operation. If non-CMA memory
> cannot be freed through direct reclaim and compaction, failing
> preservation with -ENOMEM allows userspace to handle the failure
> gracefully instead of killing unrelated tasks.
>=20
> Add __GFP_RETRY_MAYFAIL to mtc.gfp_mask so the allocator still attempts
> full direct reclaim, compaction, and retries, but skips the OOM killer
> and returns -ENOMEM to the caller.
>=20
> Fixes: db8da4fd667e ("mm/memfd_luo: don't use memfd_pin_folios()")
> Signed-off-by: Tarun Sahu <tarunsahu@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210074617.4423=
06-1-tarunsahu@google.com?part=3D1

