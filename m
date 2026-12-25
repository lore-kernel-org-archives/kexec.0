Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 849D4606A322
	for <kexec@archiver.kernel.org>; Fri, 25 Dec 2026 02:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q2RgMAEi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZnysz9r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=96L0xE/5S7aSt520sKoh46PbfERSPukC6TwoZK/oanU=; b=Q2RgMAEi0jPKv1
	tk9/TbBXTG4hv73cgfCjTXTgUPUc5V59gq2Dl3+PN5tgUUtps85owlTOD2ojRRVzbqII2JuKRuqNo
	6aTTOxJ8d/c2XPTQAAi2PLca8ZRtQaszEo8epBGPQE+EtgcN0yaNshEO719Jx3FeDM/T+oNr/CwXK
	hg4eVUuskFPPdjJQgdUzGKq8hvQu8k+NdKHt3jnOT1jOcmi4Xy1wtByW1us6TuYpefENjgKmkJ5ba
	iMs9jYFm0bpeKIoNAEx7XLUQYf+TiqcHk/h1+BDjvggahhplAuGxs8SZFjzm4bZY9OcaW2D4u203l
	Ziv6+ntq8288MuUYocBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xguh3-0000000Ftnt-12Ps;
	Fri, 25 Dec 2026 02:06:05 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xguh2-0000000Ftnb-1wdK
	for kexec@lists.infradead.org;
	Fri, 25 Dec 2026 02:06:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5CAC543CA6;
	Fri, 25 Dec 2026 02:06:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B02441F000DB;
	Fri, 25 Dec 2026 02:06:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798164363;
	bh=96L0xE/5S7aSt520sKoh46PbfERSPukC6TwoZK/oanU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CZnysz9rmZbEWTqAXxP3mxMxTTDybIYlOJcUXGAyxsQYPTFfQkCRD5jM3ZxovpPhG
	 Ik25NIDdE+O8PB/2RIF13mPenWEHsR++i+zzXEfmcW6zSDYtQkCVPkU365zVIkmTsP
	 yX+L7BaphIQ+0bJpMD5jrwUMHq4l8hv1FA/UvAzf8sXgpZFq78eIf1t7rmNSdsB/vK
	 9qJPtZLlc4ofOwo8Kogly92i14+G0/Hv1QiEk6oq9JDNv9+gfgOkoB5vSeqrHObgU5
	 NGhshX8Le6O8fbhQDTrP7rPd2tJLUsuAhqOsnQP9SbeWK0kzoqofVgapLZn+lG4ZGm
	 hLTEvigP1wDcg==
Message-ID: <sashiko-outbox-287846@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 3/3] of: kexec: remove stale kho properties even
 without kho support
To: "Pasha Tatashin" <tatashin@kernel.org>, akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org, linux-mm@kvack.org, liveupdate@lists.linux.dev, conor+dt@kernel.org
In-Reply-To: <20261224222938.811248-4-tatashin@kernel.org>
References: <20261224222938.811248-1-tatashin@kernel.org>
 <20261224222938.811248-4-tatashin@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 02:06:02 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] of: kexec: missing Fixes trailer for commit 274cdcb1c004 in
  kho_add_chosen()
--

commit 2596e94217a7389e8b307f90f3772c7b48d2baf0
Author: Pasha Tatashin <tatashin@kernel.org>

> of: kexec: remove stale kho properties even without kho support
>
> A kernel built without CONFIG_KEXEC_HANDOVER ignores the kho
> properties in /chosen and can reuse the memory they describe. On the
> next kexec it copies its boot FDT, but the code that removes those
> properties is compiled out. A third kernel with kho enabled can then
> try to revive state at addresses that no longer belong to the handover.
>
> Always remove linux,kho-fdt and linux,kho-bootmem from the copy. Add
> new properties only when the current kernel supplies a handover.
>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>

[Severity: Low]
This fixes a bug in kho_add_chosen(), which was introduced with the
#ifdef wrapping the fdt_delprop() calls.  Should this include:

  Fixes: 274cdcb1c004 ("arm64: add KHO support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224222938.8112=
48-1-tatashin@kernel.org?part=3D3

