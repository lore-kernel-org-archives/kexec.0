Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA34606A31D
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 19:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c0LL/s3D;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KlFtSRdB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0VqUs2Gkgvyizk2i0+Axk31TGKdXaXDMZ751iybevO8=; b=c0LL/s3DXsWNIgF5y+tSTjuJvv
	JZsR4h1JfRksmOyGHVgO3UYAm2qxxnztWJ+xJuzQVQ90QDXLmTl1SiLKsX2gZYYSaRxZ8JEJfqnXr
	uXBO3Sae9nOCrQ+UmbggEy42DX3qzKl/DH/GwPuhGUsc24FWUbxuq1lHPKsNmiQTk2HSA2voIBMPS
	jTrbmzAGgpy4czOPxgHK7WhGdcxxRu7/5YljeLO7f8zOMs7+kgT7oRwEkzexxmsiLPA1ex7K62rik
	juTEFXXLgC65dYQmTb2dR16Lnf+cvlvoDl0l6SuS1MpU/4AApkQJCxSwZJtLUXMfZbMjbpm39JNym
	MUmz5WGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeCi-000000072mD-0Qf0;
	Mon, 07 Dec 2026 19:16:52 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeCg-000000072m7-0Gsg
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 19:16:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7C6A241694;
	Mon,  7 Dec 2026 19:16:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B354C1F0093B;
	Mon,  7 Dec 2026 19:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671009;
	bh=0VqUs2Gkgvyizk2i0+Axk31TGKdXaXDMZ751iybevO8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KlFtSRdBG7sEFMwTGQsLTHucjSD32bi2zf6LN/V/kAKFTbXvXMs5saz6cPHzL0QVh
	 lX+/B4aqtoJqnqaeL5M9g2zLts7gn/HaMGzPW8PrGOxY2WuFGrXT/4pNQn/4pYTBla
	 nL8VmWeyTwGFPAMAADjK8HjdFpSIRPdxhPRxHZRI6wDi94PIWt3ZD9KYPT/B51exxH
	 LmNayGEXCYzoIqkBjH27U5trqNvICecScsro3km2wFygGFs3zPyjk/6beIuGaxWrWw
	 q+/ikTQYZXknNihm/r1vxOyIUUgo6vPLEr43+rJOX6VsyDTILfOQG/zdVYPFZMBob2
	 BYC9kA4JMv1uA==
Message-ID: <sashiko-outbox-254853@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/8] s390/kdump: Reserve crashkernel CMA memory
To: "Mikhail Zaslonko" <zaslonko@linux.ibm.com>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>
Cc: "Ilya Leoshkevich" <iii@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Dave Young" <ruirui.yang@linux.dev>, "Jiri
 Bohac" <jbohac@suse.cz>, "Jonathan Corbet" <corbet@lwn.net>, "Usama Arif" <usama.arif@linux.dev>, linux-s390@vger.kernel.org, kexec@lists.infradead.org
In-Reply-To: <20261207175424.3406224-3-zaslonko@linux.ibm.com>
References: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
 <20261207175424.3406224-3-zaslonko@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:16:47 +0000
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
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] s390/kdump: crashkernel CMA reservation can straddle 2 GiB
  zone boundary
--

commit 1a07babc796dab84538a1c80aaee534c0e6df95e
Author: Mikhail Zaslonko <zaslonko@linux.ibm.com>

s390/kdump: Reserve crashkernel CMA memory

This commit parses the ",cma" suffix of crashkernel=3D in
reserve_crashkernel() and passes the requested size to
crashkernel_cma_set_size() when not booting as a kdump kernel.

> diff --git a/arch/s390/kernel/setup.c b/arch/s390/kernel/setup.c
> index b60284328fe3d..b330facc01f33 100644
> --- a/arch/s390/kernel/setup.c
> +++ b/arch/s390/kernel/setup.c

[ ... ]

> @@ -658,6 +658,13 @@ static void __init reserve_crashkernel(void)
>  		crash_size >> 20, crash_base >> 20,
>  		(unsigned long)memblock.memory.total_size >> 20);
>  	os_info_crashkernel_add(crash_base, crash_size);
> +
> +	/*
> +	 * A kdump kernel is handed the CMA ranges of the crashed kernel
> +	 * instead of reserving its own.
> +	 */
> +	if (!oldmem_data.start)
> +		crashkernel_cma_set_size(cma_size);

[Severity: Medium]
Can the crashkernel CMA reservation straddle s390's 2 GiB ZONE_DMA /
ZONE_NORMAL boundary and become permanently unusable by the primary kernel?

On s390, arch_zone_limits_init() splits ZONE_DMA and ZONE_NORMAL at 2 GiB
(MAX_DMA_ADDRESS) and memblock allocates top-down.  reserve_crashkernel_cma=
()
calls cma_declare_contiguous() with base=3D0 and limit=3D0, where cma_alloc=
_mem()
only avoids the lower 4 GiB when limit >=3D SZ_4G + size.

On a 3 GiB guest with crashkernel=3D256M crashkernel=3D1G,cma, cma_alloc_me=
m()
falls back to top-down allocation over [0, limit].  With crashk_res at
[2.75 GiB, 3 GiB), the 1 GiB CMA region lands at [1.75 GiB, 2.75 GiB).

Later, cma_init_reserved_areas() -> cma_activate_area() ->
cma_validate_zones() rejects the zone-straddling area.  Because
reserve_crashkernel_cma() calls cma_reserve_pages_on_error(), the pages
remain PageReserved and are never returned to the buddy allocator.

Constraining the allocation in reserve_crashkernel_cma() or cma_alloc_mem()
to a single zone would avoid leaving the reserved pages unusable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207175424.3406=
224-1-zaslonko@linux.ibm.com?part=3D2

