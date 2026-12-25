Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F7B606A324
	for <kexec@archiver.kernel.org>; Fri, 25 Dec 2026 02:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eN3UauR5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9rOJnI9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lQZiussDREt/WARAWRaI6jYHe1D1IO4qFEMjGCXxa6M=; b=eN3UauR5h0laAT
	ILzI8D/vEveIfLo+8v1COleZketzX6gNsiw/qxxbjywV/O/Tuo6YrbR+Y3gzyZ2qS8vY4hl6IaPEs
	mDYy7OIO5HbREEshtUNfKdQGbRPFrHeK2UZoLHbO0Ad/NMxSEZUtR4M8IKvUqRjp1NcviBEAlRPEO
	hmkXOXlRKlqX+FGpBDnh/d3rYK5ay1nEBoDIK+gNzetDkBT/Z8VIAwqxQaV12MrLfDvlgnMY1toev
	aMo9uhUlxttjuuHEPRrVSAVfQxAH3MUjHmk5XINg+dfOWieVfsduVPMU844eOS1jPWJliERjk7TTf
	9ie8LtqKZTTbofePGvaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xguh3-0000000Ftno-0lYe;
	Fri, 25 Dec 2026 02:06:05 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xguh1-0000000FtnP-1clb
	for kexec@lists.infradead.org;
	Fri, 25 Dec 2026 02:06:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 83BB461193;
	Fri, 25 Dec 2026 02:06:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A78491F000D9;
	Fri, 25 Dec 2026 02:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798164362;
	bh=lQZiussDREt/WARAWRaI6jYHe1D1IO4qFEMjGCXxa6M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I9rOJnI9I/acmCZ+xUwF54fTRPE7f7M80LLqG8CJRCS76mQWCNO7ebEwoIIiUW4Hm
	 JrNQOA20zKJBIC4rDjLbjNcDTpaYLNuJv3dT4Bcn2Lr2T/s7DYoLKtrII8MVEz+7Fg
	 3PXIrpzRhgzRjJM9u7FAM2jWb9dw5dhpkLlNDolH+ywWAcZqNftvbhLNcm73/Gi988
	 8korJd/1dWTJk8vei/DhcAJ96SQD0g5+Np+UrOui0mR1n4afmFfMZ02VvyGhQAZWHN
	 FzoKFIrPxjio5Q0TyIREbGuR2ZB8rUnTUj2pqbcUxvDET8P6sd48ZxnJUDOpjR1f2h
	 DkY2FTzpgYp2Q==
Message-ID: <sashiko-outbox-287845@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/3] mm/memblock: use get_unaligned() for kho memory
 reservations
To: "Pasha Tatashin" <tatashin@kernel.org>, akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org, linux-mm@kvack.org, liveupdate@lists.linux.dev, conor+dt@kernel.org
In-Reply-To: <20261224222938.811248-3-tatashin@kernel.org>
References: <20261224222938.811248-1-tatashin@kernel.org>
 <20261224222938.811248-3-tatashin@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 02:06:01 +0000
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
- [Low] mm/memblock: missing Fixes trailer for reserve_mem_kho_revive()
  bug fix
--

commit 91741e4c39872eeb3c4b835e0eb9f76eff268378
Author: Pasha Tatashin <tatashin@kernel.org>

> mm/memblock: use get_unaligned() for kho memory reservations
>
> reserve_mem_kho_revive() reads the start and size of a reservation
> through phys_addr_t pointers. The two FDT properties are only
> four-byte aligned, even when the reserved memory is page aligned.
>
> With CONFIG_UBSAN_ALIGNMENT=3Dy, a kexec with reserve_mem=3D12M:4096:oops
> reports a misaligned load of start. With reserve_mem=3D4M:4096:log the
> shorter node name changes the layout and the load of size is
> misaligned instead.
>
> Read both values with get_unaligned() after checking the property
> lengths. Use the local copies for validation, diagnostics and
> reservation.
>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>

[Severity: Low]
This fixes misaligned loads introduced when KHO support for reserve_mem
was added in reserve_mem_kho_revive().  Should this include:

  Fixes: f99230780211 ("memblock: add KHO support for reserve_mem")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224222938.8112=
48-1-tatashin@kernel.org?part=3D2

