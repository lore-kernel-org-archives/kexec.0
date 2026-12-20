Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8DAD606A685
	for <kexec@archiver.kernel.org>; Sun, 20 Dec 2026 21:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iXpLKjZc;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dQBMxVye
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W/Z6QPjBDRE6JQ7d7+2EzEi1okxbm0kgTMAVkZ8XaxU=; b=iXpLKjZcQCurv6YyDgfbuYav6G
	bX0DoTWt19XJ5ouB1qGQyPmW+N6nW8NDgHf/Oa+T3ouudeezlwtMaMQ4SpxerDdJ9aJ9/9XL9cFNs
	EaDfld70HT4o/jYEtseQ6vJmFyrv4+zotDjwyOBVz7XpBz4ajpIVlALFnhh7Dc17tyxBNHI021u4J
	REO5mxm64wXcz2g0P/e/eUDAUTNWnNZfAIT0hhq1z4HLzbejrf88Ukwn7X69ABoYtDd/BOd2M0muB
	PJ21J4jY1MaQjpalLrzAW7mSID8xLJ2yj9KsoI+9Mul/DZTUnhg8nD51MNw9XZhK7OhKBcVW0zyEV
	O8FP1t4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfOfB-00000006oXq-2USp;
	Sun, 20 Dec 2026 21:41:53 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfOf8-00000006oWN-2qf3
	for kexec@lists.infradead.org;
	Sun, 20 Dec 2026 21:41:52 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso33651425e9.1
        for <kexec@lists.infradead.org>; Sun, 20 Dec 2026 13:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802909; x=1798407709; darn=lists.infradead.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=W/Z6QPjBDRE6JQ7d7+2EzEi1okxbm0kgTMAVkZ8XaxU=;
        b=dQBMxVyeiwf8GO0/x1FYy2PMuq5NuFCBoXoX7yrIYtub+Pnjo8//YZv4Jz8njCg/H7
         pq3MAG8//zl3wIVeiPC+KOCiM5PLaESgo8vvrNfMROjvgkx3PRhYiV4ZiQm//WiXukqq
         oavolelpuqq25v8QtSBgCZFz7bQZUF3inzCqg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802909; x=1798407709;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W/Z6QPjBDRE6JQ7d7+2EzEi1okxbm0kgTMAVkZ8XaxU=;
        b=ZJKoO2E/WehmGEllAuKvDSd8nfN7e82MHJ/A37tFR/sOuvc2KCOb/O5NCxbxB+mS0P
         rNwNqlbS8I7TMV+86Lcf6SOL8LXZ9jZM3B5owh//A1v/6/KRaQUd2hnBNJakJoscMMMN
         Ns5Tn4YjRX0jolX7IwWIBotpTANkL7VEwru3fDU8z3phr7inmMLPnxatWw2yllrUWqwt
         NzAo61ydBekUZ1vd+Ok1JWg63EKPcvyRHXfTjxrUtCMO1ImhK/jLu065GDDJHBQ2Q7VN
         /U20l+vuLmsJ65SwfRoo9hP5yuEphC7I1AemW2oJm/nFysmWRzTznfchOmfq9Srb/Fld
         oU4Q==
X-Forwarded-Encrypted: i=1; AL+hErFkknvm48ONxXjDruM8Vd1PQmMQm+T+Z2eCAHQ//H4+oE5XjnNyFP8ImabO3WkE5QfC2qIMag==@lists.infradead.org
X-Gm-Message-State: AB4q+uGyzE/JN6HkEbaSRpW/Hpq+5X6I09roTQUyhwBl+bZY7VxBW5VY
	WI06MUAKhBl0ULDe+aqDIXUSOiN93rv3D7aWCcb7Bj1C6azk6/fo1S5Os4l7YiToSsk=
X-Gm-Gg: AZFdTZc5mQ2sC3gMP8UxWd9taystHL/OXsgX8tO0v1as9r7kopffI8SEdlzNinyHV48
	NhkkFQ4BrTIEfg6/A2nZqjUUQWc6HnBGNss4XtpZA2wNJ6qjVad42geh2aZ322EsrbqmysYDnT9
	ADmc+gginwLzkcvbuqNlrClJR6lk2kmcwq0X4wEQrC9LkTsSYbzSj55UelOiyH9g9X50Iq6xXZC
	6c7sMMMsIvQ0vX8A8gfnMJvPDPxF0ebZJJP8OZ0ueH4Bdhwlc5TiG6CLPotVF9IVaYYO88eUgZu
	cnQ8lqn7ZXZzW65CZhqDcs5grpooEeWC7RuHL5TUd9uBxhVAW0BHNCjhQ1UoArjGmSk4SFxiVgM
	mj1zxkLOk+7WJN3j/pLZSWhkOjVE767k7AkFzRsyc/PiVA/CbTUjsE24qxxz5pfqu+obakEThX/
	PAWWGliebhdD/cnqcsmNgHsM609+0CrY7E/UUBSu8wstm51xbH7SMvrcP1f3P/DWeACSDFzt6ZH
	xpPQFq7d3ft0MXFZjcyGyLChwU1k/pVyjyZ2U6o8EG6pnPAY3Cf604SodkY7xY4tkyKFw/C5FzP
	CWWPXc6IwrkrJQzruE0U02tOtZuZIAhykmz6mn1HFkSJibJiSkGBiwGCTZZXm9qBy4CDVcclewu
	rOTmjSvbRJg3QciKsdtn1gPohkvgR15lcbwCqHxfg3/DQTZuzuxTNKlA8BBk7bImMxyKKMGKcdM
	+ELLe9n3Zi+fwoDBShra645eHjwTd/VUUifnUQ2I27SOo4zOvCWAF9tcwOznjVvEy4XF3Tx0VCM
	kXkiRh3pFqQNXH5BPZdlBBzTVDDnYm6rSmx0CxV/dY=
X-Received: by 2002:a05:600c:4f87:b0:4bd:b6b5:6a33 with SMTP id 5b1f17b1804b1-4bdb6b56af6mr67571855e9.7.1797802909153;
        Sun, 20 Dec 2026 13:41:49 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm13326307f8f.9.2026.12.20.13.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:47 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:45 -0800
From: Chris Down <chris@chrisdown.name>
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/7] liveupdate: Make failed retrieves distinguishable
 from dropped files
Message-ID: <ayhLmfxB3vpBwNEU@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
 <796edd4ceaa5cf5a28403dab816c04c47754c4df.1795857773.git.chris@chrisdown.name>
 <awyHcLHeKAYz-8-0@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awyHcLHeKAYz-8-0@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_134150_747632_9002AE55 
X-CRM114-Status: UNSURE (   6.14  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

Mike Rapoport writes:
>> +What:		/sys/class/misc/liveupdate/incoming/
>
>I wonder if we want to link this from /sys/kernel/liveupdate or that would
>be too much?

Pasha would prefer /sys/kernel/liveupdate/ as well, so I'll put it there.

>> +What:		/sys/class/misc/liveupdate/incoming/sessions
>> +What:		/sys/class/misc/liveupdate/incoming/files
>
>For instance, I suspect that 'sessions' and 'files' would grow new attrs,
>so maybe it's worth giving each a directory?

Sure, v3 will give each a directory inside incoming/.

Thanks!

Chris

