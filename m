Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A6C606A31F
	for <kexec@archiver.kernel.org>; Wed, 16 Dec 2026 10:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P56qnS9C;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hlZ73vUP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TyUN0m5CuUkC5rss/cmmPBEMEe3fUWncvLOqRIsKfBA=; b=P56qnS9CSFgrI3
	5JL+M8Sh3Jcl7yG2BAnqsXqSm8FYUfhYHO+kKvwpbCZ74OhJZrQjwJxlWIsyvEv9Jmptof3TVREdN
	kftgrgUVwAgB+cK/w6CaUoDh3sU9a9hrTCf5kKaBQ3dgTY3l3CkKLQZVsvllRnlHzdcHphzSU4iOa
	RSL9aGpeXL35tkynb1NTEYTVUJP8rI+I+rHEUPqqLWcZsnXLsJBRGMruJJ95wjaYljbVkdn51A0gK
	b6XVLwqiKLkjsL1POBrC6N/Wxde+ooOnG/9zhxFZZmtAb0XZBp3Mx/sJ4vcQZIPOxwTZn5mfwK0f5
	8o5Dd9f/FvGp0d+L2GvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmFz-0000000DNwo-2uDZ;
	Wed, 16 Dec 2026 10:29:11 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmFy-0000000DNwO-16ym
	for kexec@lists.infradead.org;
	Wed, 16 Dec 2026 10:29:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 56B65626CD;
	Wed, 16 Dec 2026 10:29:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8DB01F01568;
	Wed, 16 Dec 2026 10:29:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416949;
	bh=TyUN0m5CuUkC5rss/cmmPBEMEe3fUWncvLOqRIsKfBA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hlZ73vUPULQaOGxGL+h1JRCChGVzI5fvax+vDksghYDdTfYhWAcAPryxmgN8Ew7J9
	 S6Hjr9DP00CW0P7Ry6UwP2cNrknRtsnSAU9Tc6uuaf+1q3ynlK2SybFT5byuNuspDL
	 MbhTj9OXOGBGPv/VOU2y2fZFJCL+HY7kzPhVpNmY7x68MNEJpjUGQDUvpLVWodMsTt
	 zjCSezX2W7tR/2zDHj8UVJQ7wUinAL6A4ywPqS9sW3BmaJxc+R+QJ7rzpI6uggoUzb
	 6xJmnQWx58xyOpN5pd1IwnwXnL0J8MvD9oxe9FLd8WOKfP17+dTOpQ28QfgPKQq+/5
	 b8yL9HqsX/5iQ==
Message-ID: <sashiko-outbox-272748@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree property
 name
To: "Seke Kazuru" <kazuruuni@gmail.com>, "Mike Rapoport" <rppt@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Rob
 Herring" <robh@kernel.org>, "Saravana Kannan" <saravanak@kernel.org>
Cc: "Alexander Graf" <graf@amazon.com>, "Chen Pei" <cp0613@linux.alibaba.com>, kexec@lists.infradead.org
In-Reply-To: <20261216102159.1434-1-kazuruuni@gmail.com>
References: <20261216102159.1434-1-kazuruuni@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 10:29:08 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") also
> renamed the /chosen property that carries the KHO boot memory range,
> from "linux,kho-scratch" to "linux,kho-bootmem". The writer
> (drivers/of/kexec.c) and the reader (drivers/of/fdt.c) were changed
> together, so a kernel only finds the range when the previous kernel
> uses the same name.
>=20
> The property is part of the handover between two different kernels.
> A v7.3 kernel writes "linux,kho-scratch". v7.4-rc7 looks only for
> "linux,kho-bootmem", does not find it, and early_init_dt_check_kho()
> returns without calling kho_populate(). The new kernel then boots as
> if from a cold boot, and the preserved state is lost without a
> message. A kexec from v7.4-rc7 back to v7.3 fails in the same way.
> The KHO and LUO compatible strings are equal in both kernels, so
> nothing refuses the pair. x86 is not affected, since it passes the
> [ ... ]
> Anthropic) and reviewed by the submitter.
>=20
> Fixes: 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem")
>=20
> Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216102159.1434=
-1-kazuruuni@gmail.com?part=3D1

