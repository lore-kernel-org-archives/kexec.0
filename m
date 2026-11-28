Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F90606A31C
	for <kexec@archiver.kernel.org>; Sat, 28 Nov 2026 22:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iHE/wUFA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VclVXUVj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Xtr+lrir5teYbnAQHVpUcqfNk/dTvDezFaXPWYL8bDM=; b=iHE/wUFAUQZM7hnsHviSh4tBtr
	4WNDcho+iKWEwZx3P6N9OuefPxILZo6rRx1XdiNCty2Z8tAorfHujEURux72pBE/rhqWPhSGB+QvK
	sAZhHeu7gCn43BotR8tUIQHTxihiQ53qS5g7pA/GU0ZOaUFjHuk75fc8vIBiCu5fi+e+cx/TETjwf
	JgPxiPJ9Ls6V9HKHaxttw5FcM9SfcmkplrLb5VOXutlCJ7JPS2fFJLnz4BEKopJvmtcvD6fLkvtbI
	oAvt8ombE0ExD7L7WxYUL8SCef2JVNcID5SQ0cf8TOqR0YNusSJTlurAwPtwebhj/jOjxhIpv4fyR
	xqXSEang==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQXq-00000001GJi-1yYZ;
	Sat, 28 Nov 2026 22:05:22 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQXP-00000001G24-3tx8
	for kexec@lists.infradead.org;
	Sat, 28 Nov 2026 22:04:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0DB5860A60;
	Sat, 28 Nov 2026 22:04:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75CDD1F000C1;
	Sat, 28 Nov 2026 22:04:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795903494;
	bh=Xtr+lrir5teYbnAQHVpUcqfNk/dTvDezFaXPWYL8bDM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VclVXUVj9pNtk+h2HDwKuy85oThDLkYhg2I+QgO+iqAXuRdj3skbvDahF8UMbywO4
	 3BLftqs6cNr9wLukAXV+YEtJqC4YkMYUDi50POLF9wPKAlS9WjmWXihkmOIE4RiFHj
	 nDZdaUhh8FtTcPt0sx4hFfy0JuB09wfDMT9kb5EMe97BOf0iUEpFB6wCXU++lwJVkG
	 Rw1nIELRbNd/2kbPu+L5CeFWEU6W0DwETodbPPc8Xs0SEYe4jOBA3+8M651FnyiG1Q
	 jNiLlpl5EUAxa++6CwPz8SE1Zlh21I/wDIPMVeXeFfhmAcNM9nKGiR5dydGgCM2TMS
	 4TqnIi3hE815w==
Message-ID: <sashiko-outbox-239065@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests/liveupdate: return KSFT_SKIP when all VM
 tests are skipped
To: =?utf-8?b?TmV2emF0IEt1dGF5IEF5ZG/En2R1?= <kutaynevzat2006@gmail.com>, pasha.tatashin@soleen.com, rppt@kernel.org, pratyush@kernel.org
Cc: shuah@kernel.org, kexec@lists.infradead.org
In-Reply-To: <20261128220130.14164-1-kutaynevzat2006@gmail.com>
References: <20261128220130.14164-1-kutaynevzat2006@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 22:04:54 +0000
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

> When all Live Update VM tests are skipped, run-vmtests.sh reports zero
> passes and zero failures but exits with status 0. Callers that rely on
> the exit status can mistake a skipped run for a successful one.
>=20
> Return KSFT_SKIP (4) when all tests are skipped. Keep returning 1 if
> any test fails and 0 if at least one test passes and none fail.
>=20
> Fixes: 89dd1421c554 ("selftests/liveupdate: add end to end test infrastru=
cture and scripts")
>=20
> Signed-off-by: Nevzat Kutay Aydo=C4=9Fdu <kutaynevzat2006@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128220130.1416=
4-1-kutaynevzat2006@gmail.com?part=3D1

