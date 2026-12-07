Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC231606A31C
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 21:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CyyNkSNP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=StFK/kOh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HlkS7Fn9JNn8Mn+GEyN2i3fzFzpnphGvZHRsfkGCQ9U=; b=CyyNkSNPDx5gLuhIUusESGfh5g
	/SvQnkU3UnZXCP/3e4MKW84FHEJBKJplL5OY4WAo3y0+WHE/RxbfVtHwf8P6h31dEq+3HTfAxd51z
	KsMUU8yGIPrNyn481xizg/sOscG9gcf2/tY/Y8/l4N+Ot2KdHN0MJChz+tcloAUpPhfkNAS64UkL3
	G0zbYx3uUJxDFSYk5lO9PtBN5Dwyqz75guPUS8OyXzRDKldSp7LFwTFAyasBTqB4SjvFsmEfw388L
	bmIcD3Vp7rVE5+lsj1p7RuqfHD/6AIYcFF9EHRZq/wVefGAoGEUUqzMbBKojxv4/hkfCn9ut/WVxN
	AnT/fewA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xag0p-00000007ORu-19BH;
	Mon, 07 Dec 2026 21:12:43 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xag0l-00000007OOo-2C1m
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 21:12:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 029124345F;
	Mon,  7 Dec 2026 21:12:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 302531F0093B;
	Mon,  7 Dec 2026 21:12:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677958;
	bh=HlkS7Fn9JNn8Mn+GEyN2i3fzFzpnphGvZHRsfkGCQ9U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=StFK/kOhWuqo0ZYoId0DAbyLC447n63IxSC1PfqrPX7aarXk3N6ElCv/cOgbOmxOf
	 htBZemSphTP/ezrxJltIjKYeshgNG//OvsMEn8jEYB/E0ItufFWaNFagLzNmF7b7Yy
	 qNsdvtaRQAoztSmD67S7fHFGaTEkVELW1RdDqDkJWUY9AQ7gXsVD+gfE2r3wMr5HjX
	 pPQFmJGTghRFXe4+37VcKErr0cXVInE6J6fQw8+ncR3nvfkRWrf0NhxR1RuhSlkXZS
	 mHp/eLBwwEx/ZeBk5CRLo0ooDkXxwA+9SkKgy6B0mgY7axY6gufMBf2OhqhsW0E0o2
	 XeX/ipUV8AY2Q==
Message-ID: <sashiko-outbox-255122@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] Documentation: kdump: Mention that the
 crashkernel offset must be aligned
To: "Chris Down" <chris@chrisdown.name>, "Andrew Morton" <akpm@linux-foundation.org>, "Baoquan
 He" <baoquan.he@linux.dev>, "Mike Rapoport" <rppt@kernel.org>
Cc: "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org, "H.
 Peter Anvin" <hpa@zytor.com>, kexec@lists.infradead.org, kernel-team@meta.com
In-Reply-To: <8f39bcdbac601d37bc939d43e62cd03588c5b10b.1796675686.git.chris@chrisdown.name>
References: <cover.1796675686.git.chris@chrisdown.name>
 <8f39bcdbac601d37bc939d43e62cd03588c5b10b.1796675686.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:12:37 +0000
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
- [Low] docs: kernel-parameters.txt uses informal slang word cromulent
--

commit 62bf931b9e71c1c98ec6f564be553a617564846f
Author: Chris Down <chris@chrisdown.name>

Documentation: kdump: Mention that the crashkernel offset must be aligned

This commit updates the kdump and kernel parameter documentation to explain
that an explicit crashkernel offset must meet architecture-specific alignme=
nt
requirements, or reservation will fail on most architectures.

> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentat=
ion/admin-guide/kernel-parameters.txt
> index dce9b8f3ae980..8a41b45b1e474 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -1061,7 +1061,9 @@ Kernel parameters
>  			upon panic. This parameter reserves the physical
>  			memory region [offset, offset + size] for that kernel
>  			image. If '@offset' is omitted, then a suitable offset
> -			is selected automatically.
> +			is selected automatically. Some architectures require
> +			offset to be aligned, and will fail to reserve anything
> +			if the alignment is not cromulent.

[Severity: Low]
Should "cromulent" be replaced with plain wording such as "if it is not
properly aligned"?  As informal slang, it may be unclear to readers of
kernel-parameters.txt, especially non-native English speakers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796675686.gi=
t.chris@chrisdown.name?part=3D3

