Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF01606A31A
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 15:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2t0RQgr1;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRQGxINJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=feZNpXmXQk5Z1pql0RepTdLS952udvfRyTbkDAiqWlA=; b=2t0RQgr1M+/KP6
	hiuMa22kuhHSulcF1Loxy7p8HyE3tIHuDNQ8HOR5jdlwZx0OY6gwtvXf/BMP7K/MHvs8FXDnhXVgt
	EdWjIeOLyTYXkTifK5j/nKhsd9YlhaHM4UiEOwAtgg0ZmDNjzQEuAJ7OmABvcfWiTLKzWT4hoy7Va
	T1SnKzwB7wwIrq0W/iUGaV4okP44+Dg4R+6RweMzgyRjZMUfzkcM7+VNdAwEp+6d6ief55fveHf7M
	OPPup6pqg5a/kupKhEaWiuKCWtwuQNMUAR0b1OxX6INy3t0SUsLmkW7NIAM2NMPvBE4lUTp0999UJ
	t5j9SuAxehagduFp7pBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkdm-0000000FLYz-3JaJ;
	Thu, 24 Dec 2026 15:22:02 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkdl-0000000FLYt-3km4
	for kexec@lists.infradead.org;
	Thu, 24 Dec 2026 15:22:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0ED9F600D8;
	Thu, 24 Dec 2026 15:22:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 581761F000D9;
	Thu, 24 Dec 2026 15:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798125720;
	bh=feZNpXmXQk5Z1pql0RepTdLS952udvfRyTbkDAiqWlA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RRQGxINJlyHautKPi6+bjyML/sCxVm/qzYsCuM1q+tWMncdwaPfMMnT1Gtq9E+juY
	 gJZihT3vx4wOmc1hSaA+qLgGa/CnOY8nrDmGQEZf5on0xbGD5VA5Hngf/d36g0Ert0
	 MQr2nZqUFhCd01z5kEJkwJytJIUkNh3EB1xzchzgJY3fBMz2bmUrn4uconUb78+aXg
	 igkKerJzSRCnb3kzDbYFk6qTu+L1YBbiJQnvKdm//u6HitJiiU+NX6Y/7F0Mv9aTJ3
	 gSfTxymEK4Qn/HHMFUNmzkNuG8c3QVNqUduVV1rVhFdFs3dNcT+Dlpzz+kn6MN7sA4
	 daWor157N+TKw==
Message-ID: <sashiko-outbox-287463@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] kexec: Return -EFAULT when compat kexec_load() fails to
 copy segments
To: "Aryan Sinha" <sinha.aryan03@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Baoquan
 He" <baoquan.he@linux.dev>, "Mike Rapoport" <rppt@kernel.org>, "Pasha
 Tatashin" <tatashin@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Arnd Bergmann" <arnd@arndb.de>, kexec@lists.infradead.org
In-Reply-To: <20261224151636.33871-1-sinha.aryan03@gmail.com>
References: <20261224151636.33871-1-sinha.aryan03@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 15:21:59 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> copy_from_user() function returns the number of bytes it cannot copy.
>  The compat syscall passes that value back to the userspace, so a bad seg=
ments
> pointer gives a positive return value and it looks like success.
>=20
> To fix this, we return -EFAULT like the code did before it was reworked, =
and like the
> native syscall does.
>=20
> Fixes: 5d700a0fd71d ("kexec: avoid compat_alloc_user_space")
> Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224151636.3387=
1-1-sinha.aryan03@gmail.com?part=3D1

