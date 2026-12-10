Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C33B5606A31A
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 21:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lbfL0bSt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPcH//bc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xhR8YP2y9vHdN5nzjuZldVdI3Y4ptzKcdU0ocqESvAw=; b=lbfL0bStXrn4PY
	WNETYmI5F6iqQ1CNIMjK2amYA6b7jYY+NNVN9eI2ChWqMF2aSYZJ7HQub85FaPhf6No5iHn3yjDh+
	qDqYfUgc29od1bvKteEblr5PtNahAhyI3TWZHo3CNaue2Sk6Ow5xpn+BJ6Du4SYbLFBYe+2Mda3Uh
	lQvUA5b/6i1pPPyhUhpASp7UGRkYRnHQpAcmeTlOFhhj8ruMYBOgd9RDV5/O3jEOJg0Xe/+muf6P9
	i8kBZJD90QTa/BE1rQBjFA/U8ARaQoC6bahxR1S925E8HPjcYOgHzNIEbzCuFII0E6tI3HcLMe438
	WEQ9m39oHJjbv2Y9AFOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbm4W-0000000GkYG-1dBB;
	Thu, 10 Dec 2026 21:53:04 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbm4V-0000000GkYA-1J3J
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 21:53:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6ADE461201;
	Thu, 10 Dec 2026 21:53:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB16A1F0092B;
	Thu, 10 Dec 2026 21:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796939582;
	bh=xhR8YP2y9vHdN5nzjuZldVdI3Y4ptzKcdU0ocqESvAw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UPcH//bcjw2ayHsw2d5/lIXWfmlV9CdNeqfQe81jXYNIfilyu5ANvD6siCNt6IDWD
	 sKbxkl6pYQe92IekE1RhBhYxqiQ3flHT+UpwX2aW/aG3u0M6Rdgb6JXiQHixAuhdYh
	 vCveE7KBlSzj7plMqs2C+wMdoJz8kXnQojL2e7SaTVrr00fINwwYQZuRusc4wmn1Aa
	 bks6W6g9C2krEgoEx80+Goxl5LmY47TAy42UNscMwW6iOw8CrFpsqDe5DhQTQ8uXvM
	 D1GxB6+holHOdZqTtSO961Kb7JAg/cpYTIdr65MdvUq6j9Qj6Bskjai/PTJVabinsJ
	 2nbHdyKek8crA==
Message-ID: <sashiko-outbox-262127@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] riscv/purgatory: move the stack to .bss to keep it
 aligned
To: "Kevin Hilman" <khilman@baylibre.com>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>
Cc: "Alexandre Ghiti" <alex@ghiti.fr>, "Li Zhengyu" <lizhengyu3@huawei.com>, "Han
 Gao" <gaohan@iscas.ac.cn>, "Nathan Chancellor" <nathan@kernel.org>, kexec@lists.infradead.org
In-Reply-To: <7hh5gkn74l.fsf@baylibre.com>
References: <7hh5gkn74l.fsf@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 21:53:01 +0000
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

> The purgatory stack lives in .text behind an ".align 4".  With linker
> relaxation, that is only NOP padding plus an R_RISCV_ALIGN relocation,
> which nothing resolves: purgatory.ro is linked with "ld -r", and
> arch_kexec_apply_relocations_add() ignores R_RISCV_ALIGN.  So the
> stack's alignment depends on the toolchain, and with clang 22 it ends
> up 4 mod 8.
>=20
> Every 8-byte stack access is then misaligned.  On SiFive U54 cores
> each one traps to firmware for emulation, and the purgatory's sha256
> check takes ~3.5 minutes instead of seconds, so kexec appears to hang
> after "Bye...".
>=20
> Move the stack to .bss, whose alignment the kexec loader honours.
>=20
> Tested with kexec_file_load on HiFive Unleashed, VisionFive 2 and
> SpacemiT K1/K3, built with GCC 14 and clang 22.
>=20
> Fixes: 736e30af583f ("RISC-V: Add purgatory")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kevin Hilman <khilman@baylibre.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/7hh5gkn74l.fsf@bayl=
ibre.com?part=3D1

