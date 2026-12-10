Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36044606A31A
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 20:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bMbhKyup;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkYsxu1Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0xJuCUjzxAmnIHIJF7h7BQR4JW7VYzqu/AATyjiBLVo=; b=bMbhKyup9HH+Na
	kJQlnzW494jxTUKZNAhwtmmubx4tfSTfCm+/G10vkoqTSIqwIJbi+K9h4g8YccBltvK8Lwy939TaN
	qQrUWKGIUta08kviiaEkJBLvylu40yTVg6d3NfarIZPmgMH9HQzQAIpV0f7iiKzBaGx6DZN1ahj1/
	EmGKkg62DI2eKPzNDMz8/2CZ3vvUh5F6mh/8FwwDv0542NYA/fs5uBr2Yt6lPyFB79HB1KGHDvP4h
	TuVkY69Jthyg0vopyVz8kC0XR23cSsZxXKlDEBNkSyH8umxZ7uos+xJq3oJc4W3DT2kwbZcjweW47
	JDRDR0fGYAFG/ZbVCVtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkwh-0000000GZ0j-3ltZ;
	Thu, 10 Dec 2026 20:40:55 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkwg-0000000GZ00-2jHL
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 20:40:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ECBEC624C0;
	Thu, 10 Dec 2026 20:40:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EA481F00936;
	Thu, 10 Dec 2026 20:40:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935253;
	bh=0xJuCUjzxAmnIHIJF7h7BQR4JW7VYzqu/AATyjiBLVo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FkYsxu1Y12quem5mUbS6Gr8DW+wARy+rncM+iLIQWlceA/UYmi+3EWKE4pw1x6dEi
	 9Tk9wVJ7fO78/9TTls1Phaqeo9nv1PQnYVulqtdsNwBp1b6/zp+HdvCc20tvStK5WA
	 yBsOX6vOgQb9ny139FTNBawGNR3eJ847gRRK1/cXYrk1GHXKxYyz34D7L3/DsNVZkh
	 k3s1J/CV8q2d+iuCg8L39zG99ee8l0727DJ8pkwR8OT7rWoqWgdg96ESwZ0SonZi05
	 Ijxee/c2bGT/eXhZNCq7L1ikV92RHAcyJ/mr5ERST4jriTDEI6N29Sc/fgRNSbT6Z2
	 cneQ0sXuzOXAQ==
Message-ID: <sashiko-outbox-262041@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] kho: docs: note that early allocations use memory
 without preservations
To: "Chris Down" <chris@chrisdown.name>, "Jonathan Corbet" <corbet@lwn.net>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <tatashin@kernel.org>, "Pratyush
 Yadav" <pratyush@kernel.org>
Cc: "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Alexander
 Graf" <graf@amazon.com>, kexec@lists.infradead.org, kernel-team@meta.com
In-Reply-To: <c290893412df36aae1ce31d2abc0e9cbefaf0f1e.1796934988.git.chris@chrisdown.name>
References: <c290893412df36aae1ce31d2abc0e9cbefaf0f1e.1796934988.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 20:40:52 +0000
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

> The boot memory regions section says that after kexec the new kernel
> only allocates from bootmem until the page allocator is up. That stopped
> being true with commit 14773e2aa4c5 ("kho: extend scratch"). Once
> kho_discover_noprsrv() has marked each 1 GiB block with no preserved
> memory MEMBLOCK_KHO_NOPRSRV, memblock allocates from those blocks as
> well as from bootmem. HugeTLB pages that memblock allocates at boot are
> kept out of bootmem altogether, and since commit fdd843f2be1a ("kho:
> exclude hugetlb memory from scratch size calculation") they are not
> counted when sizing it.
>=20
> Signed-off-by: Chris Down <chris@chrisdown.name>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/c290893412df36aae1c=
e31d2abc0e9cbefaf0f1e.1796934988.git.chris@chrisdown.name?part=3D1

