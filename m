Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA7A606A322
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 22:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qA0yFWpq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChYG9KwP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7NjW93RL1vbAPoZSzdbC8+gGfH4DxcoLH1V3LsN3Xz8=; b=qA0yFWpq5uq4mnLKgel2Sc74+Z
	eF1MidSel38ch8zCBm+VQbD/vRTL+xyYXl7SPvEPlVWfczjlvshFCNN+TvkMk0lwEwMZhnySa+uez
	I0AoETV/Uu9SvRxgfQ6vcozi/awP/qIEF+zKOgFbUZgI+tBc46UVXpx1hHrocDSy9N9VWDwWq0O5e
	lp9nvdosNHiEdLPVUgM+7bNtKGAf4SWik0S2JNEEKwgOnnqwI70gR/0ukubZCQfwnt2jEz1P9yxeH
	V7tmUMDd2OVCA4ecF5HHaAduFIHpTaD+0CU03Z94aEXoPTOiRyZ56yQCxmZ0wz4ew7jY2PAfTr7lJ
	AxI4nG2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtBI-0000000CxF2-2eMI;
	Wed, 02 Dec 2026 22:52:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtBH-0000000CxEw-24oo
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 22:52:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 37CC541853;
	Wed,  2 Dec 2026 22:52:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEC6A1F000C1;
	Wed,  2 Dec 2026 22:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796251927;
	bh=7NjW93RL1vbAPoZSzdbC8+gGfH4DxcoLH1V3LsN3Xz8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ChYG9KwP3aqwVsMTOjJ/Xbdu3T8Vaz2BQgppUap4G5225NXztKgg9ZAGDhke+0LPH
	 DWapyp+oMn3QB0fshc4PlxZfOIuOSNxeT8wjfKSWmdL6IoRNbp65hIBBbCyrFAbqaz
	 CX3yUjEnSmZ7LzenBT7+/q0ogOaGVr3HWMQaWw8QKosPrluFKWLL4IzVHm/9CbMblP
	 K5Yf5+qesExlferPai6yi6kQAvv1zdnLA7dZDRZYWw+Y6nQEUdXiQhsyPQXAMnW3Ys
	 xZtI0FpCVyeHuMXpjVJYRfFUDUPh5cgapsaQpxPa7290wnsYYC4KQFS6kkhwq+hsWM
	 jZrWjpLmC1wdA==
Message-ID: <sashiko-outbox-246698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] liveupdate: Return -ENOTTY for unknown ioctl
 numbers
To: "Chris Down" <chris@chrisdown.name>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Shuah Khan" <shuah@kernel.org>, "Shuah Khan" <skhan@linuxfoundation.org>, kexec@lists.infradead.org, kernel-team@meta.com
In-Reply-To: <cover.1796251200.git.chris@chrisdown.name>
References: <cover.1796251200.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 22:52:06 +0000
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796251200.gi=
t.chris@chrisdown.name

