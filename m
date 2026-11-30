Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5622F606A31C
	for <kexec@archiver.kernel.org>; Mon, 30 Nov 2026 02:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Flaa0djQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jBhTABuv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GTMVmXqO3SQcCBLZ3rYKpVTaWFOhGjpePpvlCB0uulI=; b=Flaa0djQhFLFNttkKfbGr6z2ml
	BCyUuD5HX5k2O2M1jOUn85rgeQjxGvs/CTHaq82HMQ00jXt5iUtN8P8lNgjz2jU9NNK+LWkTFIG6m
	2TqEpa2DykPuOu/9WioPb+6TeTj/zEcy9LrRpT04LFz5R0U1krtnbb1JY/c6v0X2BP3DaYf1Uf/w+
	o3eMk5DuG0jZp4pOMxDt57dKd/gS1O55hgKGBylsP1pONGYFzIFmqOyGhVws+xC0HP7ydsNCt8c5i
	UsUgfa1XFmtzovLz0gA4jOJnxAQ1WGdI8Roy3M00hNMaQwHHK+xiJ1ZfXAdJro0SfvUZsxaHrHGZO
	b3pB1hTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrPS-000000031bY-3zCb;
	Mon, 30 Nov 2026 02:46:30 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrPR-000000031bN-09wE
	for kexec@lists.infradead.org;
	Mon, 30 Nov 2026 02:46:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C832A443A4;
	Mon, 30 Nov 2026 02:46:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7BD11F000C1;
	Mon, 30 Nov 2026 02:46:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796006788;
	bh=GTMVmXqO3SQcCBLZ3rYKpVTaWFOhGjpePpvlCB0uulI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jBhTABuvu3uIfVW9PmsyQETEGaKlWp0yj8tnI+vXWJCVT0f4+iszK4+IudP0HoBX2
	 FnStAoXd9xrADBu7xElxaU0B9SU+obfs/nVQtMtvDhNjzqIpDZizmQmYotaDjt6M1E
	 BfXNpPnZPHXhxrrzSHv/hXetMDjbl9tMeDXO4PdKUfqjr1GWqCPF04g77uLN1Ldpq3
	 N2yhGTUyr4RNs09BuNokmFgg9ya2F5F7y81eVHsY4lQSa2H9/jtm31EsBcDBgWeWAN
	 vbiua9O7aDxZ54L2scyJegLPUSowr8aK2l63eGAqAoV88hx+8zjeFzvv3URYUClvAa
	 C26lEg5qQO1uQ==
Message-ID: <sashiko-outbox-240263@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] mm: memfd_luo: pick up seals added after
 preserve at freeze
To: "Long Wei" <longwei27@huawei.com>, rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org
Cc: shuah@kernel.org, akpm@linux-foundation.org, kexec@lists.infradead.org, hewenliang4@huawei.com
In-Reply-To: <20261130023247.2728481-1-longwei27@huawei.com>
References: <20261130023247.2728481-1-longwei27@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 02:46:27 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130023247.2728=
481-1-longwei27@huawei.com

