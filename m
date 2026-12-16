Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91352606A31D
	for <kexec@archiver.kernel.org>; Wed, 16 Dec 2026 01:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kyiiyI9B;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=esQh2YpZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SYFYPyDaTy8tI+rYRDaSSHcdqdb5di4IQNvIYzolJv0=; b=kyiiyI9BkYzjAx
	nkGAYO49R0LWzC3HVrO/6+h+1IZ98/e2SWfjx27R7OgeED3etRDvrhuAlvnzsFTOWs+nudTwvANl9
	WZmO5T74AN6+ZYsqBdqHKwwu0wMKPqWilKGtQbghNg2tmhLeeqUNMzwdRXzMU3YDM6AAu67HJf+YU
	nQW3xtLynBsGmPLuc0GCi2cVeyTEr9xjS7h0NloZxyJZ4F8bXE9hO4h2cFsJPBFCeGGjszhnoL+W1
	hVeaM87BhoPmEGL8RbJEYZJB1SkquF1Fc9dpGJtItTFn7fHCNfZNDFG07dqZytxxJvNLVzhP9/LkV
	lZoOkAX5KypEgx1ZbmLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddda-0000000C2EZ-0ht8;
	Wed, 16 Dec 2026 01:16:58 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdddZ-0000000C2ET-1CcA
	for kexec@lists.infradead.org;
	Wed, 16 Dec 2026 01:16:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9290C45093;
	Wed, 16 Dec 2026 01:16:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 354681F01565;
	Wed, 16 Dec 2026 01:16:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797383816;
	bh=SYFYPyDaTy8tI+rYRDaSSHcdqdb5di4IQNvIYzolJv0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=esQh2YpZ1q0WlXZSLEPBeiPeEsh7sUxXXuxiOv9GGaa+ki0JXyQCvzElH3euI+Luj
	 PMs5Q1hi9lcPjsVahs+N+9mPJpPtyfKcOovaFJn4wp5AW5rDcuMr09ce55XWJAHdjH
	 BvgnrtduUzapfJeTPBj1kAdXMcQ2Rg4oShHgKqttZ6SANRSApEMexPVhSPEB3j1TFn
	 jaG+Zcgaj+EdHeTFGLRdxkZKt0TkDoedCqSwM6XDNtJAPwkwho+SIfElwOxoov8cX6
	 ByLVGDktkI3vBGcRM5cDM8tJ8y3Npig2Qz3c+0ky5D+227p/ah9BmUQPl79AhIau4u
	 Qdh0VyW7Oek3Q==
Message-ID: <sashiko-outbox-271761@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] liveupdate: Serialize the number of files using an FLB
To: "Samiullah Khawaja" <skhawaja@google.com>, "Pasha Tatashin" <tatashin@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "David Matlack" <dmatlack@google.com>, kexec@lists.infradead.org
In-Reply-To: <20261216010411.1220204-1-skhawaja@google.com>
References: <20261216010411.1220204-1-skhawaja@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 01:16:55 +0000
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The outgoing FLB refcount tracks both the number of preserved files that
> depend on the FLB and the references taken with
> liveupdate_flb_get_outgoing(). luo_flb_serialize() writes this refcount
> as the file count for the next kernel, where it is dropped once per
> finished file.
>=20
> If a caller holds a liveupdate_flb_get_outgoing() reference when the FLBs
> are serialized, the serialized count is higher than the number of files.
> In the next kernel the count doesn't drop to zero after the last file is
> finished, so the FLB finish callback never runs and the incoming FLB
> object, its KHO memory and its module reference are leaked.
>=20
> Track the FLB refcount and the number of preserved files separately. Only
> the number of preserved files is passed to the next kernel. The refcount
> is specific to the current kernel and is not serialized.
>=20
> Fixes: 36882f339239 ("liveupdate: Reference count outgoing FLB data")
> Signed-off-by: Samiullah Khawaja <skhawaja@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216010411.1220=
204-1-skhawaja@google.com?part=3D1

