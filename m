Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19201606A32D
	for <kexec@archiver.kernel.org>; Fri, 18 Dec 2026 11:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JJskH3E9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Evc+6MkQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=f6jH4CxlgUwU1jg9RxjKqUyYWL/UbzniEr1h1hBgqgA=; b=JJskH3E9wxl9Ok
	RPHC48i2Hv/Gbgbr6lJncqjDCWxw/GwcjKwnUG7EUqgWUvWqwzAUXnAV5zKcUUMsGp3xTKDezHpGh
	gO8o0aUdI8BhkarccjqBc5pQvuHTxWGlG0v0+Bwn8+jLxCExsgEhxrFFQkRdtEXop5H9lTynDLxDp
	Yt+Pg6AaLMFczPV+VRL49PI+sOCqX2qGE/KN4RbffwafsoOYh7zcIA/uXE7yD3ahpR6aY5K/ZiQqt
	2ImBFZexxKEErZb48cPKzKAAIPoYRXNvFFpOrgm6+/jXRvD71aIPiANYodaqi1QI3O/KEhEgdafDN
	XZk3EqRtiL/zxDqXPxzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWLF-00000002DxX-2h5l;
	Fri, 18 Dec 2026 11:41:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWLC-00000002Dvu-1lrn
	for kexec@lists.infradead.org;
	Fri, 18 Dec 2026 11:41:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 725EA441DB;
	Fri, 18 Dec 2026 11:41:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF3521F000D9;
	Fri, 18 Dec 2026 11:41:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594097;
	bh=f6jH4CxlgUwU1jg9RxjKqUyYWL/UbzniEr1h1hBgqgA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Evc+6MkQYW4UkpKWTDOUOiI0jmX0kkWZQ4tXd6vdiAM9Hl8OAPwNBWHb0CDeY79OZ
	 MwwgMt9+qYK3iNqV6GTxBh4Pj/+mprf1/rQ9VYWNJ4klZjIt4ASPiNrErMEFKKAMLg
	 cqWveCMTv5Jat+PuADTgF6/1h1J0Q5iRRsbZtsQ2ftOZydq2dtifP4dZj/U5YIaAzg
	 9jIWkbrGt5sV47zNxQDikPClliVAV9LaCPewuXY1fk13PTy4OdimXDqDHnoZNqAKuC
	 ZYhxzkmQJIjBJoQMdn3aEU92U3qgPnAzRIavYX9nFFNMlHNolsbdWwG8SBAtWVE3aL
	 rEV37XS3lc10g==
Message-ID: <sashiko-outbox-277479@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] mm: memfd_luo: reject seal additions while the
 memfd is preserved
To: "Long Wei" <longwei27@huawei.com>, "Hugh Dickins" <hughd@google.com>, "David
 Hildenbrand" <david@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Shuah
 Khan" <shuah@kernel.org>, kexec@lists.infradead.org, hewenliang4@huawei.com
In-Reply-To: <20261217113820.220143-1-longwei27@huawei.com>
References: <20261217113820.220143-1-longwei27@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 11:41:36 +0000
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("mm/memfd: reject seal additions while the mapping is..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217113820.2201=
43-1-longwei27@huawei.com

