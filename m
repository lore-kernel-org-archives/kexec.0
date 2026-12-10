Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54298606A32F
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 12:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=49IdIKMD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OaI41xiK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GC7i0rJzRv88++5QqKWIk96z/HTuGvJ2Dt10VFrllIw=; b=49IdIKMDmoDMUt
	VURwf62AfVIqxdSOPp2ZPU7UtHZv238hTC6g6KDDi3NECMAi40PsEBw9n5wj4knjeKTeO2MVwR/jY
	rsZJohnJCH6lO0FaFl4I9sWYu6RTvitRS67Dqcu/wUP6RDXIgpBuHc/4gfJrLy8EqpHK5IYXFMj2H
	iJ4d3/FCvbq7pfzjm3OXTOfidNkfk2ecKVZAa30sqKH8khx+VtgJDt0JPGcQBsnu2sMZdU+/ADldS
	qInb8lacwosMeErtjL4rwbkPQ6idzy88iCAOi4Ohi6bG2mvzM1NnUNtBfy5YuX0sqIb9T1gVupo3E
	DrOJBXIRZoi7dwCMzUWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbd3y-0000000Ewwk-0EXp;
	Thu, 10 Dec 2026 12:15:54 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbd3w-0000000EwwK-1oPG
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 12:15:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B374B611C0;
	Thu, 10 Dec 2026 12:15:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 194F51F00A04;
	Thu, 10 Dec 2026 12:15:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904951;
	bh=GC7i0rJzRv88++5QqKWIk96z/HTuGvJ2Dt10VFrllIw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OaI41xiK++k2vVhCUTXLaybsxKQvAt3w0KGVrRcrQmM0YrQii9B2cbW+blYFWWjHf
	 Ry35dHMlLpcFzC6y0Ngew6i16rLCtQR4PQzZEwyp7Hn5O/xGewfyt1QF18FIxcn/mH
	 ouOUVH7OV7pyE9y9uSHZ1qPel2rSgUooC9RMJ6GN6MyAGXQ+DcZkO/R8yRdqI7jvaD
	 M9hIWDYO/ZDvkFXrQXTgeM6jqRO+u6lzL7RUMpoQYoazYG+oRFKp7+lS3NMFoKofVR
	 yDfKdhpZCFlasXMcvaJ5E/it3y1fklEu+UqBHyCfgBfGKZ5MWPVa8bzMUA1wvxKD//
	 kYu6zvjAltkFA==
Message-ID: <sashiko-outbox-261007@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] kho: clarify that KHO is an expert feature
To: =?utf-8?b?TWlrZSBSYXBvcG9ydCAoTWljcm9zb2Z0KQ==?= <rppt@kernel.org>, kexec@lists.infradead.org
Cc: "Pasha Tatashin" <tatashin@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>, "Alexander
 Graf" <graf@amazon.com>, "Jonathan Corbet" <corbet@lwn.net>, "Randy Dunlap" <rdunlap@infradead.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>
In-Reply-To: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
References: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 12:15:50 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> KHO can affect workloads even when no KHO kexec is performed, but the
> documentation and Kconfig help do not warn against enabling it by default
> on general-purpose systems.
>=20
> Make it explicit that KHO is an expert feature for controlled environments
> where its impact on the system and workloads is understood and tested.
>=20
> Link: https://lore.kernel.org/all/CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=
=3DfJqaa-G4_1Nyw@mail.gmail.com/
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-kho-expert=
-docs-v1-1-5dc14bb88f7a@kernel.org?part=3D1

