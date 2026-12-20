Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6070606A31A
	for <kexec@archiver.kernel.org>; Sun, 20 Dec 2026 13:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IQp1H4ZJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DasYqrC4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+g+cihN/nHc+D4Ph3dKcX5nF1RkW4znwRUzhRSm10GE=; b=IQp1H4ZJvWbiOy
	39lXD88Vbu4V1nKbxOdFaa3J5dmYns1vQPozbK7OQJpzgEjIPSEHlGC8oYqqhFWBFK+tl9kt3/wVP
	Gg3MpRBbV/PDbIp4cPIST/93ucSW++e6XXB2Ecp4N9h7tUtj6R9Ep6/hgg03vPq4M0rzGp7K7wuHL
	z6IxI3W1PzydfqjmrBDe5+J0mbhPtlgPinwNiHROK0Y4iG6K7+KFRplRji6uSjIFCqo19D+i/9mmf
	uvrbNsW0Lo8SOFXid8W3z/Zuu3BoN058+yJHwu96mIcFT6T5XbIu3RfJyqU4J5QNhKDANmxFxD85/
	5eyoV/KIIGXLU1SSwRxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGeC-00000006D7H-1PH6;
	Sun, 20 Dec 2026 13:08:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGeA-00000006D78-490Z
	for kexec@lists.infradead.org;
	Sun, 20 Dec 2026 13:08:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 10EF560F9C;
	Sun, 20 Dec 2026 13:08:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 696E01F000D9;
	Sun, 20 Dec 2026 13:08:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797772097;
	bh=+g+cihN/nHc+D4Ph3dKcX5nF1RkW4znwRUzhRSm10GE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DasYqrC4nf2NqGrqXKCv8wQc4sb9zuuGpMn6opEOffczvTLHvbd0sQyiXCEzgawUq
	 3K6zAFsKcKkblPeqfRnNQNu3cx9VgJnCdg7eVYYSDzO21ErDotnfSb5kxDzIyIn280
	 EBImoCFgtumtTRSNZVnGmSDPtJfXySJ11EjQHha4zPoeSblJtQQTFx9cYnrOsZcd6f
	 sgJwZsHLcu6jy3voPKHl9ZHDAjVgyTOo23ud4K53O2s6/x4nx/+yGByglZUm2X2g/l
	 Zdwxbb9zr+m2vk31vCHEAWCVAvodT4vSaAOB1YV8ewzJLnrWVIn7b/xbEsvMrhpjjU
	 qre2g8w/zDK3g==
Message-ID: <sashiko-outbox-280361@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] crash_dump: clear keys_header and reuse flag on
 error
To: "David Maximiliano Hermitte" <davemadmaxxx@gmail.com>, rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org
Cc: ruirui.yang@linux.dev, coiby.xu@gmail.com, akpm@linux-foundation.org, kexec@lists.infradead.org
In-Reply-To: <20261220125633.6117-1-davemadmaxxx@gmail.com>
References: <20261220125633.6117-1-davemadmaxxx@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 13:08:16 +0000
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220125633.6117=
-1-davemadmaxxx@gmail.com

