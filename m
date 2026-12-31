Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3BF606A684
	for <kexec@archiver.kernel.org>; Thu, 31 Dec 2026 18:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kplo90oJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BD8kYWy+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ce3o1/SoqsNYVPP/8ynWpkcFrEvrIZAsermekGaKs4c=; b=kplo90oJYxotN4
	gZpVNGYlThb/B49yn9CHQLvWCB2eLOPTWA27FIguU9trL+4og05ThY2uOL57n5iDX+Z92K+DtsG40
	6yj0gs9+y0Q9KkPa52epfqPhGwleHJy+/wkwT0wREqIe9i0z7aEABwuSumNh4vjUR67DKV0ayQKqT
	YHEmLcpVZmYomVdTRTqqiv6GlVTnWhgiikRx6pE0KLPWn4kw5nchXDWqSqJYfEu+1KgoLYXWbjezP
	FByYON83oTIQE8jl8sKWrKTK0t7rgG8oN1ItqScCB0t9niuhAeFTB0QZejVSJRuLpEBSxyCumcb6W
	EYst+mbUAyxbyXCBQGDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjLHj-00000000QXr-3Teb;
	Thu, 31 Dec 2026 18:53:59 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjLHg-00000000QXe-1kDm
	for kexec@lists.infradead.org;
	Thu, 31 Dec 2026 18:53:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8B93A60CBA;
	Thu, 31 Dec 2026 18:53:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4D2B1F000D0;
	Thu, 31 Dec 2026 18:53:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743235;
	bh=ce3o1/SoqsNYVPP/8ynWpkcFrEvrIZAsermekGaKs4c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BD8kYWy+eZxumkjK9pjXZkmmeHz28woS/WWQDOrbKJzedFCKvA+OUtQOETv57rBRp
	 o2XToWCB1VYiaCzMWd0HFd2BIHe6yaV9m8Nd3c3lAPPV/aXukl30rue2xLDoyTUWCu
	 DhIvTxYXXIYcVePP8eOdVaXeQ8v4DZuBYLcp8VwhHVv4JSJ2fHmmJTKeViKmsOOITG
	 s6dKF3iX8SGUvoDpi56KYOaqQtIyOImlHnkydPMfkhbZp/w95ZElBbs/9ER4C2wi8U
	 4Au1NdVI9nZpQoBhsuKGeY0CIkZFnHSKviRheUADdhwulig50gpxcNa97Ab3AVYGHH
	 e/VMCj2d7q8Sg==
Message-ID: <sashiko-outbox-294159@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] kho: read 64-bit subtree properties with
 get_unaligned()
To: "Pasha Tatashin" <tatashin@kernel.org>, akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org, linux-mm@kvack.org, liveupdate@lists.linux.dev, conor+dt@kernel.org
In-Reply-To: <20261230185325.3308678-2-tatashin@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-2-tatashin@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 18:53:54 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kho: missing Fixes trailers for misaligned FDT load fixes
--

commit 586efd3057c44737fa66daa159b54d896596b1e8
Author: Pasha Tatashin <tatashin@kernel.org>

> kho: read 64-bit subtree properties with get_unaligned()
>
> The FDT guarantees only four-byte alignment for property values. The
> preserved-data and blob-size properties each have a 12-byte header
> and an eight-byte value. Their values are 20 bytes apart, so one is
> always misaligned for a u64 load.
>
> A regular kexec with CONFIG_UBSAN_ALIGNMENT=3Dy reports a misaligned
> load in kho_retrieve_subtree(). The same access can fault on machines
> that require naturally aligned loads.
>
> Use get_unaligned() to read both properties and to compare the saved
> address in kho_remove_subtree().
>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

[Severity: Low]
This fixes misaligned 64-bit loads in kho_retrieve_subtree() and
kho_remove_subtree().  Should this include the corresponding Fixes tags?

  Fixes: c609c144b0e8 ("kexec: add KHO parsing support")
  Fixes: 8e068a286aef ("kho: update FDT dynamically for subtree addition/re=
moval")
  Fixes: 85e41392820f ("kho: persist blob size in KHO FDT")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230185325.3308=
678-1-tatashin@kernel.org?part=3D1

