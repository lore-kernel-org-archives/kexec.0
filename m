Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C845606A32F
	for <kexec@archiver.kernel.org>; Mon, 30 Nov 2026 04:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XAIJgIPz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSq8LUMf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kH/abdRJQ6b669THVRv4VXhsx0Pw4YUicwY2bcwKG7U=; b=XAIJgIPz3+nyL2FpQMfCu60wvN
	s2lPay1Dl0XUOlBpjbwl4nHfc2+kylWWCcNhaCoEJpePlSKfGqTQdg6iPSkAaiJ4wVzqHuWaeYgA1
	TX5eA8yEZs8g7xRquuTIkpASzjwA0Y1+ck+04rOPMuQ2nAOhLnnOz0Fdex6P1xoyEWqW96Mv/hDb2
	QxJQqQIEfhoWrWIf8yfJMBaujJ4h0Sjm/6u9MuvpQw38Q0VrAURn3iId+98vg0BSsD49DoxSBBJAZ
	CdnkiX2aS6tvrSl2zYZ/La218UrOjKsFY4Fw6MyAsmau41bSMnT0S8A65io4+JMrg7M5omi1nfuoe
	CSpkQBWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXt0B-00000003CUG-404k;
	Mon, 30 Nov 2026 04:28:31 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXt0B-00000003CTw-2UDI
	for kexec@lists.infradead.org;
	Mon, 30 Nov 2026 04:28:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0308642DB4;
	Mon, 30 Nov 2026 04:28:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48E701F00925;
	Mon, 30 Nov 2026 04:28:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796012910;
	bh=kH/abdRJQ6b669THVRv4VXhsx0Pw4YUicwY2bcwKG7U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RSq8LUMfhSB+6URXpWkMcRBqxB43MfTzbxt94nTZMnQDIm2qLVPdQnkcgJTVvCf51
	 LOZ+xHPT+iIUL6D2eVoCiidIbxIk5LhMWqw81mFaAi0hS5esRwJ1OI0QJ4LUCpASFb
	 Arv/xB22V+I/bvrUnghVq+JKo9J3vZ280GdoaJKm+PtBgvyHkgM3h6D9NoFxa48Crc
	 V0ZdbGW1dwU7TNHQsrmYvcOKc9e/0cY2rS7FcMRq2wIa5h78LqJBXYaK7GIiqSRcSL
	 oS3YozF48/BpuxYDOdN1sROI71CXBZPNwWA3S+m0ueQsXDYcLRyvLLdR48JriuSEUa
	 o4hL4uFE2akDQ==
Message-ID: <sashiko-outbox-240351@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] mm, kho: count KHO bootmem in CmaTotal and in
 zoneinfo's cma
To: "Chris Down" <chris@chrisdown.name>, "Mike Rapoport" <rppt@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Alexander Graf" <graf@amazon.com>, kexec@lists.infradead.org, "David
 Hildenbrand" <david@kernel.org>
In-Reply-To: <cover.1796006500.git.chris@chrisdown.name>
References: <cover.1796006500.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 04:28:29 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796006500.gi=
t.chris@chrisdown.name

