Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA3BC606A333
	for <kexec@archiver.kernel.org>; Tue, 22 Dec 2026 03:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eadj5h3M;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKpFziQf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QBFv8wwCTTBNKTJ/Y3znxq/vT2PFcQV5JHK6HRr03bg=; b=eadj5h3Mr4iJEz
	UUZ7/nXa1dwsQX5LU1larbOUVVku+YahKSYONItkR7bnC7D958xTClM4ccKCwTuBE62sU5YGuDZPZ
	gYn5oGwWBiqFRcgo/RRELyHDXxd0T5u41h9gHs6TIEfgY6Fw0Bq2VSyAe7n9/tuUviP2zgO1cQEi1
	/LgEL0HWv149coFJYoqI5bEBocwKG0Ftu1SYULdbobYX+iQig+o7W7WGDycGyOwEMdZK3bPKZbgqB
	IRKzQgszC75hrfSbyKQ6PgBU8zeP5EDqps+KfbM/tgipRgeTGM6BN58hDPcSnVT7nPdC0HQBKNCLA
	jDuZEPGCJoqsB3IFDBgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqBu-00000009Xuk-1rCo;
	Tue, 22 Dec 2026 03:05:30 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqBs-00000009XuY-1TYD
	for kexec@lists.infradead.org;
	Tue, 22 Dec 2026 03:05:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A870E41230;
	Tue, 22 Dec 2026 03:05:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C22D41F000D9;
	Tue, 22 Dec 2026 03:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797908726;
	bh=QBFv8wwCTTBNKTJ/Y3znxq/vT2PFcQV5JHK6HRr03bg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=nKpFziQfasYIN7ZzczGCbhWmucMsO9piX8VyQj9uEEhbU2/eTPLH6mpmL1IutG5Oe
	 rNDV1uwg3nWcpCf8ex7OznElWCj5xnMN5Xw6vxOm3Cz090l6V0gU4D0S7ItIFnPQdk
	 LyDxGklykf8rHeP/ZHVkgkIHHaq8st8eROml72ERPq+0W/VXG5aAw0IAAYJ71c/alt
	 qLSy92ObFHo8UTJfrettTTiRo652cVPiVpm39TgMiyWTCPkdXzGKSsDOmTAIpf3DPi
	 US7akrhFXClLXbfjwQc13ZJoPuJpkFRp+AprioTvlKPRnwmWC4FZ/y0zbE/0soFCAw
	 1QE+aF0516a1A==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] liveupdate: Don't leak FLBs whose files are finished
 before retrieval
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, liveupdate@lists.linux.dev, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, 
 linux-kernel@vger.kernel.org, leotimmins1974@gmail.com, 
 David Matlack <dmatlack@google.com>, 
 Samiullah Khawaja <skhawaja@google.com>, kernel-team@meta.com
In-Reply-To: <84f7907575eb8f7276df16a87892907aff0d8d17.1797784803.git.chris@chrisdown.name>
References: <84f7907575eb8f7276df16a87892907aff0d8d17.1797784803.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 22:05:23 -0500
Message-Id: <179790872310.2593083.12652009595067039508.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=513; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=8ZDSqlkuLNo3y4xd/LY86GhlGlaiju7if03dCgETK98=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKej0Q9woEK+XL22bdY31Qmx/t3jpaRtGATSM+
 7lNsIQAIc2JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayno9AAKCRC7dyhM23N6
 3rCfEADI04ZDO6esx3t0+lfXGPKWY/ZsMtbNGInU5DiGVuQTiwJB12ZBC9i+d3/amf7UcWWKeUu
 ogFUo+Ao9mj7px1qezBOqQ7NTPLB/dSYnxYsNFAhs/kfMYp9CGG1+lYUqxSyMawRGW/59JCvK8g
 LuzPmhQEL9Vp+7GF7jPhgBhUMMyv3ZCFxn4vD2imXtTP0AnxYLcEOVcfAcYax81WVjFSFMyDjOO
 AAUMUXYK7pMdRTSyOm0XoYfDDgUe2Zh0/7ksZshu5gnAK+JLYlRJ1EkrlwxQsabTCXMCauD5bR9
 QDn8UtBeQBKRoy0I1wZ/msvV+JP42x/pTHig6/CB6XKDxq3Ryfhx+5S7dQh+NhVJc3Lv6E4XNBY
 Q3MRQhs9wPfLyRpHMTppM7NeIm/selGe9FsHc462Hjgftbkk6XNlHB3qXOnT9jiqdktLEGeC+9I
 MqBo1Xj939NzvuKjjm8T5G208tiz/sdgMh4HmONitfIzYPmAl7I2rtAaUqNRNarHxmb1O8ibhlH
 hMQI2VzCcHDGxg71GDPruXZxNEBcdH1kZekgpdiqfRwHRdG1fWYJDuGGucEAFhXCt+JZnsQiQ4d
 eJcHeNE3RILhMwlv+XYOJcfdK74knP3li2Hy+iZxIF6nOi6uaH7yxSyfL9lDirKTw6gFVfxDjVU
 s6cTDMVEBDhjOxQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026 08:41:22 -0800, Chris Down <chris@chrisdown.name> wrote:
> An incoming FLB's count is loaded from the previous kernel by
> luo_flb_retrieve_one(), but liveupdate_flb_put_incoming() drops a
> reference before it retrieves the FLB. If nothing has called
> liveupdate_flb_get_incoming() by the time the first file depending on
> the FLB is finished, the refcount can underflow and we never call
> ->finish().
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


