Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE1BA606A696
	for <kexec@archiver.kernel.org>; Fri, 11 Dec 2026 06:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U+G7U1Km;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCQ2Dp+X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sKA2ViydA+9ytkHV9EEcUDolsa4rBZWH5kI4KnzGqQU=; b=U+G7U1KmhhXEeG
	8edhKQjdilQIsnlXRER8hSySI0f2JRMnMcrck/bAEk7jriA/BeOy6lk4EQO2Li7MpClsNSd2BBNUO
	/udADHgHD7XO+XgUY5/KJsUg6Sj1VIjtvmUsnvkw5GKPUjSxpWJv6UjCByxGBaWVobmAtn4U13Vp1
	AHsQhhVhGcmI74Oah12XiZPg2ng9QN/ijJQLFuVKXGDOWAL1hIfuf2Uh5g9ipUfivlYDJkIp8fYho
	qsMtNovIC+03z1UFFmJ7i6eTP4wbjA9wP6Meruz1SvaBt15Rjzpct3Df3gc4GSpo8akrTXQzM74jz
	lqsw9LPXpSL6jYHmCyTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuBN-0000000HRMV-2Z1K;
	Fri, 11 Dec 2026 06:32:41 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuBM-0000000HRLt-3j8d
	for kexec@lists.infradead.org;
	Fri, 11 Dec 2026 06:32:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 743BC458C9;
	Fri, 11 Dec 2026 06:32:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73C3F1F0092B;
	Fri, 11 Dec 2026 06:32:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796970760;
	bh=sKA2ViydA+9ytkHV9EEcUDolsa4rBZWH5kI4KnzGqQU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hCQ2Dp+XbixJOXR9c7HuoxyJk3Jz8MotFytXFI+x6o7mhlf2DkmnVygHqf2hGmtkW
	 hA32WcEDdTaSxwJgc6nEP5O8XeVbd2iwG+TeJ7cJMRaGxuGyx/FdonCQUdzYZaxvDy
	 piettUbqsjFjk+fl8JAdK1AECQizUOiWSnPD6WFDki7ldoep3Q3GZBmQ2a/lf1xrhy
	 aYwc/GEAcVt8cAalT6oPbehZAtVfKOFuoCGHP6FYveIV2nTvBUnE0iky2rhTTEBxPm
	 TbOw8/M5cw1ggokYoYN1DCde4QgD1cmE6d+2A/n0Sx5RrQiTgyaCbU/SrCfjCvlzhL
	 wdqTazt3TNDzQ==
Message-ID: <sashiko-outbox-262704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] riscv: kexec: fix kexec_file with CMA-backed
 segments
To: "Han Gao" <gaohan@iscas.ac.cn>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>, "Andrew Morton" <akpm@linux-foundation.org>, "Alexander
 Graf" <graf@amazon.com>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Baoquan
 He" <baoquan.he@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>, "Nick
 Desaulniers" <ndesaulniers@google.com>, "Bill Wendling" <morbo@google.com>, "Justin
 Stitt" <justinstitt@google.com>, "Li Zhengyu" <lizhengyu3@huawei.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>, "Yao
 Zi" <me@ziyao.cc>
Cc: kexec@lists.infradead.org, "Han Gao" <rabenda.cn@gmail.com>, "Kevin
 Hilman" <khilman@baylibre.com>
In-Reply-To: <20261211-riscv-kexec-cma-fixes-v2-0-839d5393018f@iscas.ac.cn>
References: <20261211-riscv-kexec-cma-fixes-v2-0-839d5393018f@iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 06:32:39 +0000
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-riscv-kexe=
c-cma-fixes-v2-0-839d5393018f@iscas.ac.cn

