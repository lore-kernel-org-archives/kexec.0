Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BF2606A323
	for <kexec@archiver.kernel.org>; Sun, 29 Nov 2026 18:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W4Y4Xgaz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJvguTY2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KM/AL9cdall2/KQMBOlQPTHxxr306HJTlFOUqb3zWSU=; b=W4Y4XgazLTmxoclkszOFVIeAQb
	NRoxFsA9lBmysd+/7q4auHa67rDPfg7KVL4cZoo0w15SZv0qYAgR879XKl9tOyl++1OLuEaF0vwi7
	DmbQogsqiHff+e5asmyEnnSbe5ABh1QN07X1+TPS1on5sNExXFhDB/62d2qa0pENHAP5CwMDxBTQi
	jzjl64/CyssXvJgZJw3OgDQZF4VCVt6R+47vK86opXfVoXl8D6zb7dhLFhpilknVKp0gyOcH/aDwc
	uZ9tUX6+tTmdwdT1CY+MsReR+q/07dzJd1QHLnZncqLFQwhg2OgHO47xl9pIU50rj2pHm4XYTdds+
	1Iw+lUbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXjdf-00000002LkQ-1O6C;
	Sun, 29 Nov 2026 18:28:39 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXjdb-00000002LjY-3n6u
	for kexec@lists.infradead.org;
	Sun, 29 Nov 2026 18:28:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5A6D46120B;
	Sun, 29 Nov 2026 18:28:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F1BE1F000C1;
	Sun, 29 Nov 2026 18:28:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795976914;
	bh=KM/AL9cdall2/KQMBOlQPTHxxr306HJTlFOUqb3zWSU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dJvguTY23GntTHevE1Gx8f4p38UvSKtwsTauVoX3ud82HXrI0HaLp3UfUjrbMwWVv
	 J1jJYDr9cLDqrfceXUUoiH1QU/YrnsQzIS938gfiC65nShcLEXAXm6cNknDzuGcL9P
	 c8vm2432/tU88p0lD4Bsxb9O4kU6kLsvMA5GFCQ/Mitx2VDCr+rFAcz0PB58JnPS9x
	 CHTTZqcR4xFTKdk+HXgiBLrdoPUIyOhJD/dj0xS0TgduFMryVqXoRWjE2ksMdx9nOK
	 6bTxXQkmVXRxt8GqEj6f9OKHiNCnD+ffAXOui/BhPS2wMo0RjTASaLfzdjvqLcMA8P
	 aqBmcEzxhfGgQ==
Message-ID: <sashiko-outbox-239909@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/7] kho, liveupdate: KHO/LUO observability
To: "Chris Down" <chris@chrisdown.name>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Alexander Graf" <graf@amazon.com>, "Baoquan He" <baoquan.he@linux.dev>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, kexec@lists.infradead.org, kernel-team@meta.com, "Breno
 Leitao" <leitao@debian.org>
In-Reply-To: <cover.1795857773.git.chris@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 18:28:33 +0000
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

Sashiko has finished reviewing this 7-patch series:

- Patches 2-7: no issues found.
- Patch 1 ("kho: Reclaim the metadata page left reserved after k..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1795857773.gi=
t.chris@chrisdown.name

