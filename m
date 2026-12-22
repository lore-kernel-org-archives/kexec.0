Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B89606A31A
	for <kexec@archiver.kernel.org>; Tue, 22 Dec 2026 05:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MVXNjMZZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AaokpNcm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ss8KfwdWgjRo5IDwl0u9d9M2HROLsRev6/Wc9RU53Y4=; b=MVXNjMZZ1dUjFX
	ymOmLb4P6y5p0UVmBrn0eBSvE/ODpT9jyaI1SBCF5EVkHjwDwXsGA2PNPX/07ykEVeeQKvGeMih1W
	B9UcEl0Wko+AggvGPLn+V5+QdUJSCb06YW/YsVKaaJFHj0treKo6d5VMe2kDbnBJpLxX3WHhh4Hej
	ZtvghoMOUA9RkGktWKNZnIcNlRkBDE0VpnRZU+G65SnLtiMkwrlieW7cOr2YB8VUS3KSrA/VUp8Rk
	uaRqT2VQ/n9bWd3XdJw4C+JyIudEe1DEqu7DoCE4BzWu1sgFc8NxUS0KbZAvf7bRiDYUZcO9fllAH
	QgB3cOH53ERFsRIpkDfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfs1r-00000009iCa-3P4C;
	Tue, 22 Dec 2026 05:03:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfs1q-00000009iCM-1K1G
	for kexec@lists.infradead.org;
	Tue, 22 Dec 2026 05:03:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BE97243B97;
	Tue, 22 Dec 2026 05:03:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33AAC1F000D9;
	Tue, 22 Dec 2026 05:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797915793;
	bh=Ss8KfwdWgjRo5IDwl0u9d9M2HROLsRev6/Wc9RU53Y4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AaokpNcmpmd0K7NWapzT8ZwyVqZRroN25yyqqanW6QxEtg/yf740i7f98YDePpEiZ
	 TXkhVMifYp1JWd8KMUTPIgzyBijH1DXMDYYCgnBVadd5QDyAbBvl3JKj+idiSkvOJL
	 nEtRvRoHBjlE9cwgzMl+KMkrB4TraUvMnsL1IO0Uw/TejuoT+21JUGQooazNenFoBD
	 pxVVflxVn5s96KPWdTi+3jlBq+Ryq/RIE+npsPmH/8yAC9BhSP2m7cPUDIA6lpRwb/
	 Ub+zzH5uqTQmrnAo7IppOIxyDAt6NOwbjPV18RcpxMdlzp+v9MntUJ+/WAVKJS15Ac
	 noMjWnReMz2qw==
Message-ID: <sashiko-outbox-283777@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/2] mm: memfd_luo: reject seal additions while the
 memfd is preserved
To: "Long Wei" <longwei27@huawei.com>, "Hugh Dickins" <hughd@google.com>, "David
 Hildenbrand" <david@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Shuah
 Khan" <shuah@kernel.org>, kexec@lists.infradead.org, hewenliang4@huawei.com
In-Reply-To: <20261222045005.1049317-1-longwei27@huawei.com>
References: <20261222045005.1049317-1-longwei27@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 05:03:12 +0000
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222045005.1049=
317-1-longwei27@huawei.com

