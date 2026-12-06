Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB60606A31F
	for <kexec@archiver.kernel.org>; Sun,  6 Dec 2026 04:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gwhYKqgR;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4wRVw0g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=THTODvJMS6zGriwCgLxODc9UGA9jSRPw/5ixipQb20w=; b=gwhYKqgRnvAmK1FacgyqDVU8zF
	Q7WF15NdtN4coHnX+6ikh2/tvvKfDMboKDqEmZuEPwOcgc04Epj72K3Z6jh8QBTQAgCUKPcU6Ined
	lzk80VvJxifLKmJYTw/xNUg9esLA355gXLWY4y4qON3nmssbDaVoEcVmJeC7mA5O5bko7z4Qq9Cby
	tSQWR1pipq2fWeFB2GIJk1qr+9WsfsLeESLUxsPcZ/n89DGKEMffxicdZ+JnNXBEYrMn90KOjoxNs
	jgh79sz92xdN0EGM8Pqb6KkoLNUtN4qFoviyzuLflU/yRab4NJUTSuzCO/bAhhbBV1Fg5PJi+fsR9
	7hs4nrkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa3tB-00000003E49-0KMn;
	Sun, 06 Dec 2026 04:30:17 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa3t9-00000003E43-42xD
	for kexec@lists.infradead.org;
	Sun, 06 Dec 2026 04:30:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 697CC43225;
	Sun,  6 Dec 2026 04:30:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F19481F0092B;
	Sun,  6 Dec 2026 04:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796531415;
	bh=THTODvJMS6zGriwCgLxODc9UGA9jSRPw/5ixipQb20w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I4wRVw0gRfwT0hitX0W3Xbm7CDvGo9/YhUA3lo6o9+PPMogO1TOmoKfCYN9m+JZ0h
	 Pd/g5T1AuX7oPFyw6bbpWB4H7p+SM61fwH/8WBHxUYtQYytRNqK3IWNHxecq9MEkal
	 +XhzSIbnsFDoJEmj7GUVowbGE9/RisVcO2oLe7FzfgxX9ubG3htBcM2J02g+i6ze7m
	 tKMsTGngn60kdKvUi9Bnwnw63UBG1ZQMYDfHvPGrHY8Jr66xy/cqoetTVlO41T2Fpb
	 mjqdjWzFVRHXC9fpO2KHpwa/OSf87+7GWlFJEZYIwTHsh0o8Be9s037F8ECnHzPYXV
	 9E0Rq58TTK17g==
Message-ID: <sashiko-outbox-252142@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] kho: handle failures to reserve preserved memory
To: "Chris Down" <chris@chrisdown.name>, rppt@kernel.org, tatashin@kernel.org, pratyush@kernel.org
Cc: pasha.tatashin@soleen.com, graf@amazon.com, kexec@lists.infradead.org, kernel-team@meta.com
In-Reply-To: <cover.1796530230.git.chris@chrisdown.name>
References: <cover.1796530230.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 04:30:14 +0000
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796530230.gi=
t.chris@chrisdown.name

