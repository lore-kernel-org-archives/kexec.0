Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C75A606A322
	for <kexec@archiver.kernel.org>; Sun,  6 Dec 2026 22:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qi8nyqx1;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TlCTcqJU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GyfcbjGYW0rMYCexvAYAIQGIcd1e2FYXmo0g3MezSk4=; b=qi8nyqx1HKwXXVvpAow0qi2yN8
	IDVDqhN9zQI8clqSQqbJ/jk2anzfmnHZkbXlUY6sVod1nsBrWKAqqSkTAjLTl8E3UPBSncIg8RmTp
	ogdvYrJw83wFs+4LCXKRxaNAthkY5lDfm5iqUn+3z2SLEULR5NgzL9NkGOR/AUhD3Bg21/IFhfc9i
	FBAhRCIqDNt7wCOo6aqfmZOOUbz7wnUyMSk3VpyC+nB2lcNFeGbb16x4USLAj/e3rusD+ZFGwu+gN
	40JaCoQ6ti/fM/At8v6KqyikF6Becc5J6kcV1l35udfNOv5A91f3BDmxhi5bJN3C8dwExgL7ZuJpG
	BY5C5XoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaKpm-00000004Am8-19d4;
	Sun, 06 Dec 2026 22:35:54 +0000
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaKpj-00000004AlQ-1sGU
	for kexec@lists.infradead.org;
	Sun, 06 Dec 2026 22:35:52 +0000
Received: by mail-yw1-x1134.google.com with SMTP id 00721157ae682-8b315dd057bso13650797b3.1
        for <kexec@lists.infradead.org>; Sun, 06 Dec 2026 14:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796596549; x=1797201349; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GyfcbjGYW0rMYCexvAYAIQGIcd1e2FYXmo0g3MezSk4=;
        b=TlCTcqJUAPBHPcP5nhbune7khHE9KqAIpKOXWxerTomKSOGkzJJWJNwz9hPGOR+vnK
         7rrSeNJJLp5Xbn/WwgRjht6B0O3/kUIeAm8Wd4EagzUKxMmBRxKGLuo7dHQJVosTO31v
         0p3wzC/P+sw6X5HUjB6om53EDZXEN5CTKGqmE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596549; x=1797201349;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GyfcbjGYW0rMYCexvAYAIQGIcd1e2FYXmo0g3MezSk4=;
        b=f0UXGmz4CtOlslLl1dg5xCJNO9MtGzTDCf7uABi9BBuTWft+lO7J1QtLmI7nncy4Xw
         C3btkSeMkAwWxWMBCA0mKdLCSwCjj46CzFiYK9vlm8ep4VTp1iemoUW3RGBNnIKlexjN
         FWR1NdRbZwt9gH1ER3FV4+PClKhP/dW9ZNgL17NzWA6O3A87ZBnJDd785E+lucFhzqON
         MVtn9Sq6OsL2WQF6l5LtpIWu7ADU9NpYoZQUn2JgLeFIylPchza1WXzKme3E2PH4cRJu
         WVnJdjSBcKA4PDIvBSRR0IX8vc+wzFDQVFln8uHtDgC60MZcnJLzvDmFUZk0NIeNBOHE
         CNaw==
X-Forwarded-Encrypted: i=1; AL+hErEzqJG1fuzXxLoYtJOPutSNMOH8nkhDGHja8QlQRs62EweWs0HCZ4EhqTeF4eBFCcGaSnVxmA==@lists.infradead.org
X-Gm-Message-State: AB4q+uE7d3UYo+l6wIaB8uRUyT0IdCW+6GSPztsco8lA+zMltsGqDk02
	JdSqBvKB7bo1A3Sh6YRWSpZZUD3EWvI7rwE3bCMAZ3z5EmLfuZ6Xt/r13cmkh/s9FRk=
X-Gm-Gg: AZFdTZfG71qS1ebHf4Un6A85fzl8z3NAz4wPcqH5sD7ervgnSoLl4Fv8qhZ8FxTNhSJ
	3p4/vmJ8J9heVO8myWdfGckQloo9kg0ghguwGCQudGmLALPA+gi8b7AG05e1UKpA28TRYgtB7jO
	t6qDn14j8Nfpkx6ewBPra8tdqGdOeQm3BPUe6grS4m3fpNmk7kBySyhmJ3Z48f3XVbJ9TEZoaYj
	tqrzGzkjgTS+cgJxjnBTvDxOMQhslkaWcYe1gdc9rTXkscbh3ZnzXDaATLRpYdYBeRUCeWO5NWV
	9bXoWfD3rId38sPjLu4yjDDPwuWgVHbgLmRZzxlQwvoX8bctpH+XHQfTSViYqCglt/Z3c7hSxt8
	vgsth11BS2DDsVgpQXAGIpttpd93qWx12v7zekBq381rdhM4TwQFb0xTIwhzz+A58mLOSSoZEf0
	so+hOZuU7GkTVP8Q/pfdE3PY/aRmm0AkJ3PiwKX3zwGSqVV+A3Xj1jKcEy1nnUeUNukN4p+E7/u
	yT8pdUkuP21HctOA8nJ/urC03teXur8MyJ2IMN54ESkRCTyS0Du1C/Keg0nER0o/ODzhfUBj25E
	vnpS/5DqC8TLG28oykl0rMkWJ+YFkErEnsoI9cTV9BYiSVn07dcNaH1xVwqjWBPTKVeRrfogFKr
	6fGLJW3FwEXanrW1BLhbWRGJ+FpoV1tPdNbkNz951FX7IGZ/Ah6yIaCVGqbhzTXysgDcbSbGJVY
	Mpkv4OmKyZzgWplll6llsOc02xEeyPHFr9pAItJ/Nm/oDxmZbbQfeNd164PhD6J+4cD/S458emP
	9OSt8AottEeoJNli3g0mWU=
X-Received: by 2002:a05:690c:68d:b0:8b3:4deb:7ce1 with SMTP id 00721157ae682-8b660638d48mr39208757b3.14.1796596549593;
        Sun, 06 Dec 2026 14:35:49 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c087b48sm3756656d50.7.2026.12.06.14.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:35:48 -0800 (PST)
Date: Sun, 06 Dec 2026 14:35:46 -0800
From: Chris Down <chris@chrisdown.name>
To: Sasha Levin <sashal@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>, Shuah Khan <shuah@kernel.org>,
	kexec@lists.infradead.org, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/liveupdate: include <termios.h> for TCGETS
In-Reply-To: <20261204123303.3067471-1-sashal@kernel.org>
References: <20261204123303.3067471-1-sashal@kernel.org>
Message-ID: <axXjQi2uEWQ_QHw_@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_143551_493691_70A94DB5 
X-CRM114-Status: UNSURE (   3.74  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks, this looks good.

Reviewed-by: Chris Down <chris@chrisdown.name>

