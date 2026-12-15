Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130FF606A31F
	for <kexec@archiver.kernel.org>; Tue, 15 Dec 2026 17:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ofQAW5Sx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcfrB++p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Opjbi2qD1DGE9HhECWWmuOWRVkDjtRo5ZlG6/iX6iCs=; b=ofQAW5SxqOV0vU
	437cRuhFdooNpx0W/37BLy9kCcrkYc1uMEtMmbBMEeEVGh2NSSWWYI/qhjEsSXYZ98l0fKZ98hz2+
	hYy8BVbqyRxsfukUtxoIEx6ryu2qsY8fhPlQ4SV+G8qK/KeWSUsTEcFfmtbPZXZdrxir7hTAS8PBe
	t2Bu7rGuKFQfyEGJB68jzEBBPt4d49IM5kDVWKN+fqc+uJiQZbJtUr3a0916+a5v12VTPfOChCcwt
	HFPh5oyglm5offzvuOgXVX/ymcgWuriJxFs7Vw0opnTfg7jZUAampy1V7qRuBzRZGit5VNDZRjbhm
	crWncHcAjBOfL0+b38PA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWW8-0000000BJT0-331M;
	Tue, 15 Dec 2026 17:40:48 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWVz-0000000BJOR-16ev
	for kexec@lists.infradead.org;
	Tue, 15 Dec 2026 17:40:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 91F5A625E1;
	Tue, 15 Dec 2026 17:40:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A853B1F01564;
	Tue, 15 Dec 2026 17:40:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356438;
	bh=Opjbi2qD1DGE9HhECWWmuOWRVkDjtRo5ZlG6/iX6iCs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TcfrB++p64A1XHlIXD2vuyUscbhqvpPaAY4mt6P24KIzs1vpknM8qetURsTm8sMml
	 bkar/4uimsIfYnMm9TWJgsjRgpCo0mow0QC8Vrk+uRVhHq0fQjbUT6seTB0kt93/dt
	 kHn+23/VmuKO3XrLlzzgEVKa7O57ahWvBCQzOgl0UWzuj4yhguDNe/OfFRtJuqvep+
	 yDREdWXv54o62EXVdyh64XnEAzErJ2oXQRGJCZIU3GlC0UTf+ZXvEMz9tNM6rg0uqh
	 DRekzexspfCdI4yWZFEQFRa+l8oHblG9w2tsYh4Ik90YgqdfaQXbvhi6f69Uh15/cp
	 GVxyOZ7v4j7yg==
Message-ID: <sashiko-outbox-271178@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] mm/cma: fix wrong reserved CMA size in log message
To: "Sang-Heon Jeon" <ekffu200098@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Baoquan
 He" <baoquan.he@linux.dev>, "David Hildenbrand" <david@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>
Cc: "Frank van der Linden" <fvdl@google.com>, "Jiri Bohac" <jbohac@suse.cz>, kexec@lists.infradead.org, "Liam
 R. Howlett" <liam@infradead.org>, linux-mm@kvack.org, "Michal Hocko" <mhocko@suse.com>, "Vlastimil
 Babka" <vbabka@kernel.org>
In-Reply-To: <20261214174009.95841-2-ekffu200098@gmail.com>
References: <20261214174009.95841-1-ekffu200098@gmail.com>
 <20261214174009.95841-2-ekffu200098@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:40:37 +0000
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/cma: cma_get_size() overflows 32-bit unsigned long on 64-bit
  phys_addr_t
--

commit e2d58bf3fe02795df7563818217a6b9e92aa4b18
Author: Sang-Heon Jeon <ekffu200098@gmail.com>

mm/cma: fix wrong reserved CMA size in log message

This commit changes cma_declare_contiguous_nid() to log the actual reserved
CMA area size via cma_get_size(*res_cma) instead of the requested size.

> diff --git a/mm/cma.c b/mm/cma.c
> index de35cfc023404..a380df91417b1 100644
> --- a/mm/cma.c
> +++ b/mm/cma.c
> @@ -678,8 +678,8 @@ int __init cma_declare_contiguous_nid(phys_addr_t bas=
e,
>  		pr_err("Failed to reserve %ld MiB\n",
>  				(unsigned long)size / SZ_1M);
>  	else
> -		pr_info("Reserved %ld MiB at %pa\n",
> -				(unsigned long)size / SZ_1M, &base);
> +		pr_info("Reserved %lu MiB at %pa\n",
> +			cma_get_size(*res_cma) / SZ_1M, &base);

[Severity: Low]
Can cma_get_size(*res_cma) overflow 32-bit unsigned long on systems with
CONFIG_PHYS_ADDR_T_64BIT?

cma_get_size() computes cma->count << PAGE_SHIFT in unsigned long, while
__cma_declare_contiguous_nid() aligns size in 64-bit phys_addr_t and
cma_new_area() stores the page count in cma->count without truncation.

An unaligned request just below 4 GiB (such as 4095 MiB with 4 MiB
alignment) rounds up to 4 GiB, so cma_get_size(*res_cma) wraps to 0 and
prints "Reserved 0 MiB" instead of 4096 MiB, regressing requests that
previously logged 4095 MiB.

Computing the size in MiB without shifting into a 32-bit byte count, such as
(unsigned long)(PFN_PHYS((*res_cma)->count) / SZ_1M), avoids the overflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214174009.9584=
1-1-ekffu200098@gmail.com?part=3D1

