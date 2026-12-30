Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8F8606A682
	for <kexec@archiver.kernel.org>; Wed, 30 Dec 2026 10:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HT9Ajg55;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIJkEpYX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Pge7nT6OGmPIFBZDXLfnsDk/E0JpqWbgcelWdwTAuvI=; b=HT9Ajg55kkVDeQ
	S4Y9oN0QyuQ9ovWBomwP++0jZ2hef05dSyB7amRhRJyCp1UQhj1qt2Bg8uJ2yCIhOfk4RGKBSEZ5s
	iK7EvQFTbwZxFHhbTxqoGTNVpPHMdwKlHlsiUCvwCZ/dEjjmoyCZA2DwdfqO0ecb+U+XX41D2M95D
	1mVgbfMrRMvoberaWHVFaKrsRnP0pNFMcfJtpuLOe62UM+1+83/ZC+sFrteI867a9dxjFnL5OcvnT
	fePe0BJvxc/ZncDzgDXCMcTnPRhfUBxnWcNJYUUNUYJ1nTG7aTdq4B5iaegSKORqe3maH865M33Mr
	00LKMPG5IbKrXExKU8hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirOJ-00000005UX9-0EBu;
	Wed, 30 Dec 2026 10:58:47 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirOH-00000005UWH-3fkC
	for kexec@lists.infradead.org;
	Wed, 30 Dec 2026 10:58:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0E78960F9D;
	Wed, 30 Dec 2026 10:58:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 360C61F000D9;
	Wed, 30 Dec 2026 10:58:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798628324;
	bh=Pge7nT6OGmPIFBZDXLfnsDk/E0JpqWbgcelWdwTAuvI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OIJkEpYXNzYqE/q80Fp1y8u4sr/FpyW0L6/4HEBLKsCyxrm5GSqgj9hJt++qZ4QgR
	 JKsdj61P/y5y8vWp1bEM8Up7ZCkjFbp+CzDX3VxeacRFJnujRcFUSzBmPYkMNHyb5T
	 PGBf7kGv5Ppz6aNNuttci+MxKESiihj2IRIgTSCwvn04tnp37tcMDhve5M0JrUMmNx
	 VD8j+zsZnEmCwm96As7twuiZkffh49rqGiDuJqjcwpZZ0PYLGXE5/JGDyqsi5w5kDb
	 5kxvmPsXPFhoKqrda1EDBgk8jbjc+x0vALg2JLPb3f/HSEBkBCNjfLNlS81et/wgcO
	 gkfuArLZWLnGg==
Message-ID: <sashiko-outbox-292731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] powerpc: Fix usable-memory parsing for skipped LMBs
To: "Sourabh Jain" <sourabhjain@linux.ibm.com>, maddy@linux.ibm.com, mpe@ellerman.id.au, ritesh.list@gmail.com, sshegde@linux.ibm.com
Cc: npiggin@gmail.com, chleroy@kernel.org, shivangu@linux.ibm.com, hbathini@linux.ibm.com, adityag@linux.ibm.com, venkat88@linux.ibm.com, tasmiya@linux.ibm.com, kexec@lists.infradead.org
In-Reply-To: <20261230104923.929019-2-sourabhjain@linux.ibm.com>
References: <20261230104923.929019-1-sourabhjain@linux.ibm.com>
 <20261230104923.929019-2-sourabhjain@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 10:58:43 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> In a kexec/kdump kernel, linux,drconf-usable-memory holds one entry
> for each LMB in ibm,dynamic-memory (or ibm,dynamic-memory-v2): a
> counter 'p' followed by 'p' (base, size) pairs. The entries are
> parsed sequentially through the 'usm' cursor, so each LMB must
> consume its own entry.
>=20
> early_init_drmem_lmb() returns early for reserved or unassigned LMBs
> without advancing 'usm'. Later LMBs then parse entries belonging to
> earlier ones. Here, the last two LMBs (a hotplugged 512M DIMM) read
> the entries of the first two, and apply their own hotplug flag to
> those ranges.
>=20
> This was seen on a KVM pseries guest with crashkernel=3D512M and the
> following QEMU memory configuration:
>=20
> [ ... ]
> advance 'usm' past the pairs of any skipped LMB.
>=20
> Reported-by: Tasmiya Nalatwad <tasmiya@linux.ibm.com>
> Fixes: cf00085d8045 ("powerpc: Add support for dynamic reconfiguration me=
mory in kexec/kdump kernels")
> Signed-off-by: Sourabh Jain <sourabhjain@linux.ibm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230104923.9290=
19-1-sourabhjain@linux.ibm.com?part=3D1

