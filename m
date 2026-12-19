Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B22606A32F
	for <kexec@archiver.kernel.org>; Sat, 19 Dec 2026 19:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OMaod8oy;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVQAaXKX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ce5ZDBqJ4pDDRrOBNPA1k/lU9QyaO1oMt3w7VdNgre8=; b=OMaod8oys+qoLZ
	TjN6Px6GzkNw+ySEteJwDOErf1wMzddTqW/kcHnX9lGscQymgHcD5iN/0I5kHO6wHD3pfUQSzt2XA
	KYE6aI26ZTvwgIryOFYgSY7loiXeSjlUFTyD7/OrVSaST/SyoDkxK2L6t0aQsA0/DYOSAQIbGxt1Y
	ptHnjHBXRTKNc/MvC9GB72B+ie+I4Ncnrsd8tQxb6xCw5zzaloAytDewK0bFOWpPtwYPhvGTGN3np
	gZqd1gRDSzU3Pxy9CmTjqLGZayzZ0Q0ZPAkGgsDSGkvWGbEliPVWKRyDlBPkyAhbzpaqt1kdX4b9b
	KgI68g1HwknJe++3Ag0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf0It-00000005HsG-1MU9;
	Sat, 19 Dec 2026 19:41:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf0Ir-00000005Hs8-3yX8
	for kexec@lists.infradead.org;
	Sat, 19 Dec 2026 19:41:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 05F6C60214;
	Sat, 19 Dec 2026 19:41:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B35D1F000D9;
	Sat, 19 Dec 2026 19:41:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797709271;
	bh=ce5ZDBqJ4pDDRrOBNPA1k/lU9QyaO1oMt3w7VdNgre8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iVQAaXKXXPzJRS8Zx6HlfmATrD9qbrravNZhr53F+ZDPsQO2kSSNtbZUnfYgyrhOV
	 5YI5UP8sG0r529OXc3AGt+sSu5wFSw+1+Io3/pTx8KvXt7SSRwxPDFleg15gyN8nrZ
	 xi9SHkgNI8Y/rYGMqF0zzY1oHxN9AS03XBroRqbA1BXxdG8KPzhZpxwvDfZMVYw4ma
	 ng5NPcwfYKdZ1TA1D/bb1+7KuSqAlwk/B9KNZ+1eoHkCtTh5EHEqWMmnGmsjfsUkFA
	 uTOMzGpmzL43iD2d4l+Y5iE9vTEF17MiOvpYzl1WxhHjt+tzu7uDQxMMt6lf/UwHHL
	 LSbhG0+R3AC7w==
Message-ID: <sashiko-outbox-279798@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] kho: use pr_warn() for non-fatal bootmem reservation
 failures
To: "Phineas Su" <pohaotw@gmail.com>, "Mike Rapoport" <rppt@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: kexec@lists.infradead.org
In-Reply-To: <20261219193734.15999-1-pohaotw@gmail.com>
References: <20261219193734.15999-1-pohaotw@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 19:41:11 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> With CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT=3Dy, KHO is enabled by default
> and kho_reserve_bootmem() reserves the lowmem, global and per-node
> bootmem areas on every boot.
>=20
> If any of these reservations fails, KHO is disabled and boot continues
> normally; the err_disable_kho path reports that with pr_warn(). The
> individual failure messages before it, however, use pr_err(), so the
> fallback of an optional feature shows up as a kernel error (e.g. in
> "journalctl -p err") on every boot of an affected machine.
>=20
> This was seen on a 16 GiB laptop running a distribution kernel, where
> crashkernel=3D reserves 512 MiB at 0x40000000-0x5fffffff and the lowmem
> reservation fails (messages from a v7.0-based kernel, before "scratch"
> was renamed to "bootmem"):
>=20
>   KHO: Failed to reserve lowmem scratch buffer
>   KHO: Failed to reserve scratch area, disabling kexec handover
>=20
> Use pr_warn() for all reservation failures in kho_reserve_bootmem() so
> that their severity matches the fallback message.
>=20
> This problem was found, and the change drafted, with the help of an AI
> coding assistant (Google Antigravity) while auditing the boot log of the
> affected machine.
>=20
> Signed-off-by: Phineas Su <pohaotw@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219193734.1599=
9-1-pohaotw@gmail.com?part=3D1

