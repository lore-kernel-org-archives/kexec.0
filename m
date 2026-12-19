Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57CAD606A32F
	for <kexec@archiver.kernel.org>; Sat, 19 Dec 2026 10:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XSIwDylw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9lB81w+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ppqWycDijeFbljDDKi71us7J5jlQgMF/HvpkBM/8vWQ=; b=XSIwDylwvMCf7u
	chPGo0Fet7nxj2mF0vy3p+S+l4hEQpnyHBqU0mAqz4rdc3NYMwiFT9bVal0jyyl5ppjhczB2M9FQb
	EMimmNCU+0KSeL/vcMB60UuqOQLNZyAJmaldn42+V07Ru0eh0BW32m1va4DW2Tdm9/wG7TrIjixOO
	iCKVYbCYLvBPo6RpsPUHu3qLN//Q04/Ng9vHzl9D9eyhJXECNqsaejH9rsz3j8HV1huKwDi6K/GSc
	QulKfjXve0sxmCWJl51rHcAyLNiMDdk2xbLF8gaRQJeS78V0FayMTzPYFWBJAPHYVN/wJtOEOeWBo
	EiOYys6W0dl7SayTKSUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xes5L-00000004csv-46vJ;
	Sat, 19 Dec 2026 10:54:43 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xes5K-00000004csm-0Dgk
	for kexec@lists.infradead.org;
	Sat, 19 Dec 2026 10:54:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6C0E860119;
	Sat, 19 Dec 2026 10:54:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACAF01F000D9;
	Sat, 19 Dec 2026 10:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797677681;
	bh=ppqWycDijeFbljDDKi71us7J5jlQgMF/HvpkBM/8vWQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j9lB81w+6nzvTRZXcRn0WNyqXf0wPOLvEdEIOfea/mpiqEzWuBfx78Mv0zHZSSJwv
	 Yxm3oD2Zp0jqlPEK0sitaTOe61JzH7jo6YAI6BROD5RVuBcnaBfOzjMEEFdqFPp5qq
	 Zy/A7P+C383j7gU3OnV3cXOPai5CNh6uw+dcMtxTU01id54hBYB5RLTJKrztOSVzQD
	 tmwvqItWSWR9TlP9HJ3BJo8XOIcBjoNlrtNIsl/6AtTj5D70uzPyVquVnoySQK5mw9
	 ASK66tzExwHmdt58QiMp3JQFIoeB+u0Nxcet2DXVSVKcSlLgvCLljeeQhSIk+EFTVZ
	 GR0DNLDXLuiiQ==
Message-ID: <sashiko-outbox-279360@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/2] mm: memfd_luo: reject seal additions while the
 memfd is preserved
To: "Long Wei" <longwei27@huawei.com>, "Hugh Dickins" <hughd@google.com>, "David
 Hildenbrand" <david@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Shuah
 Khan" <shuah@kernel.org>, kexec@lists.infradead.org, hewenliang4@huawei.com
In-Reply-To: <20261219104039.40070-1-longwei27@huawei.com>
References: <20261219104039.40070-1-longwei27@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 10:54:40 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219104039.4007=
0-1-longwei27@huawei.com

