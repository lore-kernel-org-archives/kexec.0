Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C267C606A339
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 15:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fKdIVHGT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpU7CV6L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Yf9EwM0XItJV1VqG8F4QYG7Ik4MtUEZh4y/r3Mc3EXE=; b=fKdIVHGT7E7/TG
	HUCgU/JRL5tIPTwzerQjhjZsLmy3DlAzZeNKwcEqvydq3lCaxbg685zVc3NffqcmVWs0yv4cI0Y+l
	UhzuYK2SVGxTWNXsEs6bAaPdcRaBx/74UFiMGnSV14HODrn44Q+/1MpDk8Mm4BiW/zCNnU4xWP8RD
	/TAkZ8sun/QJHVXx1fODg1D0tU4NEUabV9SsuKG969XqK636YLgj5xrILN+gpKBT1mpWOhoICA+dD
	NX7zqlsuWIsnQhaZWDDr2G10A0xsM41MhF6XSHgyFzzcYkC+xnzBBqOYWNm0ndN+V+WGOiWm1uxUo
	Fu2V/619TD26GNYCJo4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxF0-00000009RTo-2DEj;
	Tue, 08 Dec 2026 15:36:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxEz-00000009RTC-2vFW
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 15:36:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 72E8645111;
	Tue,  8 Dec 2026 15:36:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 918751F00A04;
	Tue,  8 Dec 2026 15:36:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744189;
	bh=Yf9EwM0XItJV1VqG8F4QYG7Ik4MtUEZh4y/r3Mc3EXE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jpU7CV6LfmQS0TiKKT8FfEBHn3QkaFzKlwWX4PHNcAcir+ngA/v/QP6ihjEiWGCmB
	 1ChI9dZUd6PvAYfTpvCj9kDQkt7SDmf2P5YPG9V5Z9KGbq2cEWLDcOhPq3zuH+4TGj
	 nh/Ml/lKLaXalABs26YCLL5bStyNUgOalvPRjYUmIWYO1lNYwgXthaRFJb7DnklWfv
	 hWKe6D7LIxjKmjCha8JnjnJAKwX4MvQHznmgM5OGyeu5Y635muaZEwcSkgE1coWomn
	 /UAYkl1fmtG+W2QFcIZGeE1LqifXNgyzFGihHLHfnOkwZ0KJwJ2c5/hYYl00b0oSMX
	 1Kq6iPumu7TEA==
Message-ID: <sashiko-outbox-256919@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] kho: allow disabling at runtime
To: "Avi Kivity" <avi@lists.scylladb.com>, kexec@lists.infradead.org, "Alexander
 Graf" <graf@amazon.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Oscar Salvador" <osalvador@suse.de>, "Avi
 Kivity" <avi@scylladb.com>
In-Reply-To: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
References: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:36:28 +0000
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("kho: allow disabling KHO at runtime"): 1 potential issue (1
  Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-kho-runtim=
e-disable-v2-0-6cd810c34767@scylladb.com

