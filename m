Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391EB606A33B
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 06:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xjjbgLKO;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iJ7ktKCl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:Message-ID:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5mFzBduMttjtlzOyfFYMyi/AN+nktM/m02mfM+377Ls=; b=xjjbgLKOTrQVOwkNEBuL4U4H24
	8nb3HJRMraoByUZPU0sK9Tzu9Iz9aDs+JuvBZx/Rut2Z/JvmuTwZRC1VI9D/77h/OraMctPWYXJbi
	lR45MWDXCZtp3U/JJxsKF1ltluhoQ1ps+UG6o69ARWLYA1E97Vz/DB7th1+Ut/IpB/rRN7Yw0kZ8I
	Xkn5d8bdaA+NXxsOMZ4MBigxvoHqCP0kTtKKFctQTxMOJJRBbe3wpiMEZnEOJ6XX+CD25aSW7hfaI
	kr63COoEwBZhmKeBzMTiA0WyKe6KoH73Mmk903pnfHopKsfw5CRyIKJ9cHRFUKuqqB6QqMTfTIswJ
	0zou/2iQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeDs-0000000AS3r-3gZX;
	Wed, 02 Dec 2026 06:53:48 +0000
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeDq-0000000AS2q-0JPv
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 06:53:47 +0000
Received: by mail-yw1-x1135.google.com with SMTP id 00721157ae682-8b30cbfa628so93930257b3.0
        for <kexec@lists.infradead.org>; Tue, 01 Dec 2026 22:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796194425; x=1796799225; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5mFzBduMttjtlzOyfFYMyi/AN+nktM/m02mfM+377Ls=;
        b=iJ7ktKClu8EVz6VIfFmJylNueTiUJcXY83x4owM8gPNC8/m3vg+0JQK2U+U3T3+b2i
         Dv60G8RqjB0jOWN2rWdYBFJRWSBbkhUO7YmQQ/Wkhyqn8lfkv0CkT9HJ+QOaudpMiJLV
         PTt6hgahIbrSUIzMvgdNKXvkKzPnr33/KHQbY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194425; x=1796799225;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5mFzBduMttjtlzOyfFYMyi/AN+nktM/m02mfM+377Ls=;
        b=nODb4d6t0F/Y/SJq+7zHRdlkefOVxIsj/QtiBojt1wXr/8jHgKWpiyaXupMXB+cbl/
         TmnxrXeAAEddxuP4nZ/5/VpNe2RPCqbOcwtAygRsu3kVXDeecnLfKpDw95UdRK1XIMH1
         Zv5XIVg7WN+YBjxqRScEBZkBhweuX6ddSpcxKHbelTM8st2FO6fhxTz1nRYfTvBK0Xf2
         SocWd1XhNSelXpI2frST0ibIuiTpbQ07zKzYn746NciYEk/q6kjWE/gHF8deDtk5Nldp
         h0B3DUQPVWcJjdeNv5HGPpi31WFHfCiU3dVIedyb0k74ksHodJJG2WDIykwqueR+qfMw
         emUw==
X-Forwarded-Encrypted: i=1; AL+hErF9MlHnUGpH9YtmQKFUqD3kRGbXLBqaD57aXszD0hKt8yZcPa5741xbvMnOSQOjPZXWOXHvCQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8jaMc1hR1D1JH7wGtZHXdADj7awWMYyMD/zKtsEmsCn95WgJRg
	K1gGohyh9CqEYBJYrzuKwbnpmBNK8i3653RVOeKmdKypahHN0835TcQ3K6FBIpwHs87a6NIFn93
	rLf02ld1JGkz6hgE=
X-Gm-Gg: AZFdTZeDvhzktjNYmaVEHkRqPd+/Avqw9/DTnXihL8V7ATkSutU7Luci4buD9Yh5fBq
	ncgHeNMyNp6Cs1FKGtHbmEfxe6aL9t3w66tfAzdjGtS/zzfTi/N0FOF2ziEi2qZ/ZmCJiHSSJxs
	9UI41EgGALlR3QPKov7L/X30SgDix3bifyaFgCtZUZk6GL7DQM0QHYYtQbZOlhymM0H0ILlZmzm
	cWvtKg6hvPx+wjC81aO2vpBN3OuVqGITBtPBFEwi572vI71k819czoNhR8xfuh4u4E++c2KvK09
	wA7NZWyWa06LMU7nM5cs3cd45a/MiYcHQHSp2Pi8XaZEZJzyTwuTiJ030EL3B6mDWFdIwEJTWvW
	u3SeGCxIkRAFHx8VxUCX1oDw+W7GGIeT/qvOgigU3EvkiS7EpvamKi+UdSCLV1pD3UGRYvrtjle
	2CvG5REqCxGCFhrxkR6e0d+/RiKrjd1+2VqlA9QU3iDjakNJV5pe+g2/cdw31G7+TTJGbgtYSnx
	WiyqeFqWnOWLh0uJbeTjaX59IKOD+necSq3pwl0UjDFU8/7i369Iq2m3mVqw7QjinTtU69sPkG8
	I3Iio/HOHggUgxNZhedMdCfamI4TUXgV161u9bx20lMCTrdvwWHeqzyDRY1hZSiF2+14xjyd4Ex
	RiPVB7FwUaQHX32zB3IFc0uMMpjhtSROOLY/M/lgjsw1w1gbyW+tRP14djAKj0fy+xSplnudpNz
	UR/TvzBaxX1/yJvhXlqCpdOyUlf4j++o43JdZuNE2GE77KHmuIl0tjegJfsK9sNVxcZAUWR93PW
	A9xWc68bToqeYK20CkusWh4efBetWgb3AdXKnxHdKeH
X-Received: by 2002:a05:690c:6182:b0:8a0:76e8:c738 with SMTP id 00721157ae682-8b5201f370cmr174075037b3.0.1796194424885;
        Tue, 01 Dec 2026 22:53:44 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028d160sm155862887b3.10.2026.12.01.22.53.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:53:44 -0800 (PST)
Date: Tue, 01 Dec 2026 22:53:41 -0800
Message-ID: <cover.1796194107.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/2] liveupdate: Return -ENOTTY for unknown ioctl numbers
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_225346_507780_F6B0C7B1 
X-CRM114-Status: UNSURE (   8.56  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

luo_ioctl() and luo_session_ioctl() return -EINVAL for a command number
outside their ops table, but ENOTTY for an in-table number whose full
command does not match. That contradicts the errno contract in
include/uapi/linux/liveupdate.h, and it means a program cannot tell an
ioctl the kernel does not have from a known ioctl with a bad argument.
It also makes isatty() on a LUO fd fail with EINVAL instead of ENOTTY.

Patch 1 returns -ENOIOCTLCMD for out-of-range numbers too. Patch 2 adds
a selftest for it.

Chris Down (2):
  liveupdate: Return -ENOTTY for unknown ioctl numbers
  selftests/liveupdate: Test ENOTTY for unknown ioctl numbers

 kernel/liveupdate/luo_core.c                  |  2 +-
 kernel/liveupdate/luo_session.c               |  2 +-
 .../testing/selftests/liveupdate/liveupdate.c | 35 +++++++++++++++++++
 3 files changed, 37 insertions(+), 2 deletions(-)


base-commit: ec459d99ed222228b3d601818fd1e24822a450d6
-- 
2.56.1


