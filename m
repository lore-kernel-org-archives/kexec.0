Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D1F606A31C
	for <kexec@archiver.kernel.org>; Sun, 29 Nov 2026 05:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h/sWEuNA;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m93Nx4Dy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pseQpNQRKXaVUB8Ui5U1t138wvprIlikpNti+io5o2w=; b=h/sWEuNAK51KZnPyYZB1W/ncMo
	q5FzJGdggCfGWPbSIVRL2mRSGF7Lp6zbQjvmm64YYI3qdC/lospsCj3/E1s3dhZOJwfiXfD6/fDlg
	gbFe0K77tTiXsbHlL1b4MmNDFf68f6diyuz+4xu3K6gcgwAkPkYsk0J5WuvqRoQGIkwwhlsThQjyX
	pTkLry0bETN5mB0wycG+DOQYKmRMt6jVLy8vQkDlJFdOTTAHDPa6kvx8LfAQXRlVU4DwMVMJvHR4L
	JeZeYXNqD0oU0MT0BNh2B/C483lr0kBp6VKFCQeJwP8Ue9UJttbeGQr9Ac1PKPdnfMgy2PwRl8x65
	WMpqITMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXXCL-00000001abP-12oH;
	Sun, 29 Nov 2026 05:11:37 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXXCJ-00000001abJ-1DdW
	for kexec@lists.infradead.org;
	Sun, 29 Nov 2026 05:11:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5BA35605C6;
	Sun, 29 Nov 2026 05:11:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE32B1F000C1;
	Sun, 29 Nov 2026 05:11:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795929094;
	bh=pseQpNQRKXaVUB8Ui5U1t138wvprIlikpNti+io5o2w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m93Nx4DyYiyJ6mrotBudA3urckOzRSpWlc3bfOW0CIol2AskhTq2XJ3WeJ26Wq14g
	 MECMBRX7pQly2G36MYpVO4itt7gyhzKYz0GNRmF8SrEom80ptZsg84EV4+ozhKFT63
	 2vK4oE5lcGHVDRQzdh2ZNWPpIYwy9C+GmT+P/MCAoHq1j3H7KhZBVxcu3fSLkmbqAF
	 iU0k77W5BcJp6TFd+faqAPYiYsEoAeiAQ918ET1TP5uDJPZOo1SLqn3yBwTRehCYwX
	 8Fn535ZzrAlus/N2X0TSUvJUWxT3l0tU5hPuwkiCQ7lqv6ba/5lP2uTrym7+rfnSX9
	 zpQEdLCO96u+w==
Message-ID: <sashiko-outbox-239325@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] mm, kho: count KHO bootmem in CmaTotal and in
 zoneinfo's cma
To: "Chris Down" <chris@chrisdown.name>, "Mike Rapoport" <rppt@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Alexander Graf" <graf@amazon.com>, kexec@lists.infradead.org, "David
 Hildenbrand" <david@kernel.org>
In-Reply-To: <cover.1795928397.git.chris@chrisdown.name>
References: <cover.1795928397.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 05:11:33 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1795928397.gi=
t.chris@chrisdown.name

