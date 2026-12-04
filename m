Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA328606A32C
	for <kexec@archiver.kernel.org>; Fri,  4 Dec 2026 12:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=booPJRoj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIFa6V3q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F+eVFd0QrXtW7pvZba9qYWNiYKQirbM5EAzT3TpGghs=; b=booPJRojL6NkVnJ6xAAlmhbsjo
	Wl3PENkmheyRoKdq7MEO6vMjoRSc9z1mTEfirozZcbxiOduvuTA747z3Aq9Feyx08u7ZX9kDeoFrF
	4dEBuyU+24SPOiHl/2Sgcxrfj32OP9vVzu/2IfX5PqfRbKkCadjT4A9TrsRRrWfoI7UT8D+1z24fG
	Vs5pr8o34fXOpPfPNydiUuWGEA1pIBClyugq7E3MRZkziRcUqWW2xoNNctjpGQ77MGG/8+qAlC6e8
	Wj/1ae5o1YssdYnr5740Oj4ZUid5DttxKSfLCr4dsXBvJP1e+frEzswQiifERymvGPKyoPK7KRYmJ
	2rRSjHHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSWd-00000000IOc-0zeo;
	Fri, 04 Dec 2026 12:36:31 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSVs-00000000IH6-3yS8
	for kexec@lists.infradead.org;
	Fri, 04 Dec 2026 12:35:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7303244D59;
	Fri,  4 Dec 2026 12:35:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 154631F00897;
	Fri,  4 Dec 2026 12:35:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796387744;
	bh=F+eVFd0QrXtW7pvZba9qYWNiYKQirbM5EAzT3TpGghs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SIFa6V3qV75epVE4weLxSTH5dzWHoSZ8NDIkmY2/loDg0Cmk0+AuC4bdaEHQb4WhH
	 XRFAP7DCoTNpwfjAJSOWykrRw43yA/fvP2Xy6WB8ToxF2UobmTUpVIKns0VD8os56b
	 tWJS92zfTWJHADpFIz/Il72qt/EtmMuNTLGT/Kqd47P4JnDUWBKbeTG11hnQTr8CVv
	 7CAA+vXQvDYCCXtW9K1v8ChxoKRPTgJiEUC8PMSELbrWOyWAHFmeq9C+U7BaK37Baz
	 lhwwI/1LY/SQ++2t+f/4gpO/4e7f18jEfzayCc2ss+44A8tTE9pfLxFWgSav1bzxIW
	 sgbNt08DlNq7Q==
Message-ID: <sashiko-outbox-249814@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests/liveupdate: include <termios.h> for TCGETS
To: "Sasha Levin" <sashal@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Chris Down" <chris@chrisdown.name>, "Shuah Khan" <shuah@kernel.org>, kexec@lists.infradead.org
In-Reply-To: <20261204123303.3067471-1-sashal@kernel.org>
References: <20261204123303.3067471-1-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 12:35:43 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

> The unknown_ioctl_number test passes TCGETS to a session fd. On powerpc
> TCGETS is _IOR('t', 19, struct termios), and nothing that liveupdate.c
> includes declares struct termios, so the test does not build there:
>=20
>   liveupdate.c:560:37: error: invalid application of 'sizeof' to
>     incomplete type 'struct termios'
>=20
> Include <termios.h>. The test only needs a command that is not a
> liveupdate ioctl, so it does not matter that glibc's struct termios is
> larger than the kernel's on powerpc.
>=20
> Fixes: 6f8be8fa8e6f ("selftests/liveupdate: Test ENOTTY for unknown ioctl=
 numbers")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204123303.3067=
471-1-sashal@kernel.org?part=3D1

