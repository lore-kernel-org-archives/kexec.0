Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC696606A32D
	for <kexec@archiver.kernel.org>; Fri, 18 Dec 2026 11:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rqb/ElVg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WksnIVPy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=846k40VpZSZqupp6vCxnXMVvfKW5FoveRIvvz0YyHj0=; b=Rqb/ElVgk6BVsH
	JOkptbs3ot0+6C1xsHdWvjq1iC8mBwEil2yHduPVqM48IWPwHvzOR8g8drsB/EclN672EOfyYqM/+
	8yqrFV9RQK0UJn7kby1pypUQtNsfgzrzKqLrF7MuQXivp8dj+N+Gcp4it4Qnso4tipm/JdRxC5eOR
	3MBEZFwrVlxuFZJTsvQw5SLL1AutkYN5veZdcHU2PQLkt5og92/Co0LO+Djn7KIB5kqOGGtYJZqsD
	QAepe6PfK2nqqygqarBjwrxaQCNVBPZrjPNVzUrNmtP23T2aAjbY6Bi+bN+ucWt1DEkn3RXjPakPF
	huBIfi+0xd50k4BY8Kbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWLC-00000002Dvy-1pyo;
	Fri, 18 Dec 2026 11:41:38 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWLB-00000002Dva-0Xij
	for kexec@lists.infradead.org;
	Fri, 18 Dec 2026 11:41:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8B25340B4E;
	Fri, 18 Dec 2026 11:41:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC4261F000D9;
	Fri, 18 Dec 2026 11:41:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594096;
	bh=846k40VpZSZqupp6vCxnXMVvfKW5FoveRIvvz0YyHj0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WksnIVPysOOgjYkaNvqEU+mQlPV1doNFJoan5EwPH+E2ReDbDfIS8bBwfE+Tcu7DR
	 GC2qPANwRO8MHQlwXzK+q6fCylSYLjpdaReYZEf3Wk59EfClT3zm+y7rhex0Q8SlX0
	 ry32gLLA5RDnm+n/0dIBtGtDXUoirbtR5/CdLfHzGH2lYved0vAKv32EvkCAEOHHVy
	 pl0I3ECfayyMhDAgzleKIWnowIUt6kWx40sHOHzXSrrg6OTviExIr37dZ2dq5FPkrU
	 7cdUA3XsFyFCZ3h7E8RH3hT2H4VvpVRxRIGOA74RybLqrgFDCkDPINXokp9wteIStK
	 jMb5h0XTgMk3A==
Message-ID: <sashiko-outbox-277477@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] mm/memfd: reject seal additions while the
 mapping is frozen
To: "Long Wei" <longwei27@huawei.com>, "Hugh Dickins" <hughd@google.com>, "David
 Hildenbrand" <david@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Shuah
 Khan" <shuah@kernel.org>, linux-mm@kvack.org, kexec@lists.infradead.org, hewenliang4@huawei.com
In-Reply-To: <20261217113820.220143-2-longwei27@huawei.com>
References: <20261217113820.220143-1-longwei27@huawei.com>
 <20261217113820.220143-2-longwei27@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 11:41:35 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/memfd: frozen check in memfd_add_seals() overrides
  F_SEAL_SEAL EPERM
--

commit 7e80d939233b6914985187b973f6373b90c78921
Author: Long Wei <longwei27@huawei.com>

mm/memfd: reject seal additions while the mapping is frozen

This commit adds shmem_is_mapping_frozen() and makes memfd_add_seals()
return -EBUSY when the shmem mapping is frozen, preventing seal additions
between preserve() and unpreserve() or between retrieve() and finish().

> diff --git a/mm/memfd.c b/mm/memfd.c
> index f9a01bacb2fd1..69e2cfd4ed697 100644
> --- a/mm/memfd.c
> +++ b/mm/memfd.c

[ ... ]

> @@ -292,6 +300,11 @@ int memfd_add_seals(struct file *file, unsigned int =
seals)
> =20
>  	inode_lock(inode);
> =20
> +	if (memfd_file_is_frozen(file)) {
> +		error =3D -EBUSY;
> +		goto unlock;
> +	}
> +
>  	file_seals =3D memfd_file_seals_ptr(file);
>  	if (!file_seals) {
>  		error =3D -EINVAL;

[Severity: Medium]
Should memfd_file_is_frozen(file) be checked after (*file_seals &
F_SEAL_SEAL) so permanent -EPERM errors are not overridden by -EBUSY?

__shmem_get_inode() initializes info->seals to F_SEAL_SEAL, so a default
memfd created without MFD_ALLOW_SEALING permanently rejects new seals.
Returning -EBUSY while it is frozen signals a temporary error even though
retrying after unfreeze will still fail with -EPERM.

Checking before reading *file_seals also rejects idempotent calls that add
no new seal bits, such as re-adding an already-present seal, with -EBUSY
instead of succeeding.

Existing frozen checks such as shmem_setattr() evaluate permanent seal
restrictions before SHMEM_F_MAPPING_FROZEN and skip the check on no-ops.
Moving the frozen check after (*file_seals & F_SEAL_SEAL) and gating it on
new seal bits being added would preserve -EPERM precedence and no-op calls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217113820.2201=
43-1-longwei27@huawei.com?part=3D1

