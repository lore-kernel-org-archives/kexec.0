Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B238606A31C
	for <kexec@archiver.kernel.org>; Sat, 28 Nov 2026 12:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D5SAG73Q;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9wzZAMZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QP5xxOk3TtiXC7aqF5ul4oSYLJF6/7yQvq7C7sPOAwI=; b=D5SAG73QuJK6ncjPh99BwqcVBZ
	JsGSQJZJplQWkyDQ0CO/ukYyllCzg14kG/g9xxdf1iY8t31GT6ldQSNk6OWxTrCn2HPiYnsky1EBC
	Yf+4UC2pll04zRNsq1dEnFZrsnmZYfXnjc+ZpgXHhsxeBbJfwTC1lFu/Hu2Cjfdy9t9E1QFt3xgzt
	rs+vUyGjh2srdZIV0CFt5m1D6Nk+iAW8+ZiiEz2wnEiMyqEGeTCslCaSHAZR6aNE4ov2ue77Z+jLa
	U6m/8GFn589wwcvpEDlzEE5X1VBlcyA88n5apXGVVqYDf6EbC09ZB9vqASZEZXnQOdRGpAfe/4Oaz
	CqYV+WFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXHVp-00000000km6-3h1J;
	Sat, 28 Nov 2026 12:26:41 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXHVo-00000000kkQ-1Iou
	for kexec@lists.infradead.org;
	Sat, 28 Nov 2026 12:26:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8B5B361280;
	Sat, 28 Nov 2026 12:26:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2C581F00923;
	Sat, 28 Nov 2026 12:26:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795868799;
	bh=QP5xxOk3TtiXC7aqF5ul4oSYLJF6/7yQvq7C7sPOAwI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I9wzZAMZDRfEz7QebcBQTCf6PA7hqEoF0OXBUFjBmnsZdTN8KyWB45zEMKZpKdchc
	 iuqlCMwaIs4m5QNrhjKACWS04qq/jC+K1scL8BH9epQoHwd8MdhDYGRPiBPpkzzl9M
	 Vr7f/3WsKIMaiGWVMpybYAXEyFE6Uh9Y/kqxOR5Gi42c8KfG8JXa6k0koQ6hJlsAQS
	 z70PeE3BgJRe9T6PIJiYexhmbDYDmtoh+bZ9JNii00qLEXJX/tBwT3vEjwShNs0RD2
	 P0E3dYed+T5PLnJ9Kcs2UUurqCX9W1Rjc5KVFeIUVL6FnIy+p8M94ra98O+qQcXK3k
	 ES4YRuxYQKJPg==
Message-ID: <sashiko-outbox-238691@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/6] kho: housekeeping
To: "Pratyush Yadav" <pratyush@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Alexander Graf" <graf@amazon.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "David Matlack" <dmatlack@google.com>, "Bjorn
 Helgaas" <bhelgaas@google.com>
Cc: kexec@lists.infradead.org, linux-pci@vger.kernel.org
In-Reply-To: <20261127122536.3708770-1-pratyush@kernel.org>
References: <20261127122536.3708770-1-pratyush@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 12:26:38 +0000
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

Sashiko has finished reviewing this 6-patch series:

- Patches 1-5: no issues found.
- Patch 6 ("kho: don't reference subtree blobs as FDTs"): 1 potential
  issue (1 Low)

A detailed review has been sent as a separate reply to patch 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261127122536.3708=
770-1-pratyush@kernel.org

