Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3FDD606A31A
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 06:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VTszGJfG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ioNsjAgn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zqZKv1c+okzMmur6ZeH1nd1VbZBK79hFiwLrqwtVgdQ=; b=VTszGJfG1uqUuRhojuIYXrMBMA
	qyaR8eszB4OKn3bpYxIQHVLXWXb1W3Eyz/SiZ4i/ir3r8cIzrH0L+MhWHDYlHvw6XQRumBY3u7ddP
	x9Ttj/uSWOFoucat9Vw8YxzBAaCujeQo6x9dDn2jsbJk8nuxJiGuOX1k03tJePsiotdBsrBuFQSmV
	py38X6kyLBg/6FhbJ4u3okxMG+/gW7O/wZ8eAZm9HM5pBdahspG3SskuhfkBf6VQ2p52Q++F3uktr
	AjlGZDI0U7u2QNViGlf9UKyD5/QJc8kYqnCSuoPvPWqCShaOK4Fu5Q0jADDvpQA8oRImSUGoSDQtn
	1EixXO4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeJT-0000000ASNQ-0LkP;
	Wed, 02 Dec 2026 06:59:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeJR-0000000ASNI-1m1g
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 06:59:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B3DDE40C4A;
	Wed,  2 Dec 2026 06:59:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E23221F00896;
	Wed,  2 Dec 2026 06:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796194764;
	bh=zqZKv1c+okzMmur6ZeH1nd1VbZBK79hFiwLrqwtVgdQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ioNsjAgnATaaI2Q3ZN1RvfjbcMo/hZcoR6K2txcujX7RaXZ/Uhc6DP3TEXbnQXvWq
	 8qETROf5chtufftPyJ784oEFlVBn9r0BZ4EFZUqTmmXF0u+nrADg986S+NGh/ZWOx8
	 YQbrux/r2ww2HJ1cEDlEu4ltQ1YkulD+mG7YGd1ftzPgVrtxwMWNN6Mnq0AxxBprkB
	 z6fY+UV8KMQba8345bHpckBE4Q9hEftqJ/hHgAZFYkNqmkj/qXizQozNa52m3zlyMH
	 TNU6krxb72pJIZWsbh+uyPM2N/rLOfG7ggPpPl7QW+tMBeK5AtGQIT+8Zx1TR4Cw2L
	 FqgG/PaGNbO7g==
Message-ID: <sashiko-outbox-245011@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] liveupdate: Return -ENOTTY for unknown ioctl
 numbers
To: "Chris Down" <chris@chrisdown.name>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Shuah Khan" <shuah@kernel.org>, "Shuah Khan" <skhan@linuxfoundation.org>, kexec@lists.infradead.org
In-Reply-To: <cover.1796194107.git.chris@chrisdown.name>
References: <cover.1796194107.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 06:59:23 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796194107.gi=
t.chris@chrisdown.name

