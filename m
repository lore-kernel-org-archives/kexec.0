Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88647606A32C
	for <kexec@archiver.kernel.org>; Sat, 28 Nov 2026 18:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ejk86Oq8;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=SUAQgLJu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B1BpSfpKomnAWXnneMgOIOUIIupPUlkHnrdwJoMfDG8=; b=ejk86Oq8d/a83sa6EAjbdF8YBB
	aKf1u2u+Q8ExjMhYot0UYDmcYsbv55hrR5/OVgZ5c2whLPtWYzEum9LJ87fAPTcjouCX1NjBOBS5o
	xDApr7ICiK2kMHjugj2qi+7uhyShSMl9lkfUiYeZHZhVhHhhDN/8LOeHhVQDOB6koPqSor/ZFUcI9
	JOlQEV2SVzDrmcgMdOSM7ZzYNvRN4oMhXmNrYPJpYoTZwhmye1MQ4PUznbYEak6oMpgCCj5vYPdC6
	BStB+tDB0Hvv/plFau6H/TD0k4mDY/8FGjiy41Sggj0V+KzyIDX4vk+DwsglA2evC7LLex/R0UOIa
	/J2uVA+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXN9Q-000000016Br-0rCA;
	Sat, 28 Nov 2026 18:27:56 +0000
Received: from mail-yw1-x112d.google.com ([2607:f8b0:4864:20::112d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXN9L-0000000165R-2bnR
	for kexec@lists.infradead.org;
	Sat, 28 Nov 2026 18:27:53 +0000
Received: by mail-yw1-x112d.google.com with SMTP id 00721157ae682-8b335eeb340so78820657b3.0
        for <kexec@lists.infradead.org>; Sat, 28 Nov 2026 10:27:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890470; x=1796495270; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B1BpSfpKomnAWXnneMgOIOUIIupPUlkHnrdwJoMfDG8=;
        b=SUAQgLJuO2PIH+fe+tiqXyHHd5cgCF/kK2u/EOovJJkznXDSK8GVauJkoQ3ZNNakro
         a44F/WhegvCd2xhwqZe/mgD56e1nF+lGV3bWd60WuyGlL+/2sXDlYBYRhDbdt8ejVfMp
         4JVY8XxLIf5Z5Ltsfs8Ez9Shtqz+WX1FUwX/A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890470; x=1796495270;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B1BpSfpKomnAWXnneMgOIOUIIupPUlkHnrdwJoMfDG8=;
        b=E47nLFzWXVG11hXKWzZAk9w92Ru1LqA087NZlQJmaHAzHckpcfjtfvmyinE1LLGOLu
         FiMeTkBqCZ9gET2uJdU+TctbnFrepZMAf8A34Cc6dIbxHs9zl/sfO7tFoADGYmekdfCn
         3NMRRLSY9uUg3XW5aVnhK6AqTfOOs16Iu+zRiePUGTa9OIdxXrg5OPV9z/D2/ztj+SeY
         96A21FQ7hfQCPkOIXhZkN1cWo9sKnYpCGCSDWymNn24MGbz6d4XvWt4CtOnh9DcMlzSs
         faGt0FBoYGVjxlSgf8tjwXDpxLP953LS0mr6TVnVoV/6vMaIe5VlUdGeLouX7IfUZByB
         Vudg==
X-Forwarded-Encrypted: i=1; AL+hErErrACSAcq0HP45VqQW4xqyXAgj2d2J5nQX54s54XI5wCfe35lWl7vl0uECARtVaALZFt223A==@lists.infradead.org
X-Gm-Message-State: APuU4Z9H7eewCATaxywQ/Xc6wArOxPTMFWwXZ7vtcxIGE5QIySGTWC15
	jaeG0haH/nACPv+Hv/2k88mwiZzJGPyNN7VtJv6IubQQhS0LJHwMMs/ZdSzgIG095mc=
X-Gm-Gg: AZFdTZfLWLU2woSWF32nS7ejG9d3UHrD9s9WWHMU/UstplPD04cU1fyoqf6y/h+2cih
	uhTI1svPjVCZ2BbIO43XjfJqH7VMaAY//XdRwoCxOCrRIXKUT3qdOpMc8ZVEbEhUDIawSu4PZLB
	qJZvS4kRORcKZvExQ78uZCbusf5t4GXKwyoPJMFhrgt2Oa4B92eCqp8ULlIwJ0l8ViueOYmpaxN
	JYzE0SUPIsJlGBjDR699wVVw2hFITRhQTnk4QgHoZ8bJk7XcmiH54Eo8kJDHEWryLjT26rJ5VLI
	GHbM6ALYUlF3uyOQN080dTQtBFiu3M4a2x5ttgnqr62127BP72Zx/h0Yqc0mQUW30uj+dFYcOkL
	GTalWZG8qpj6SVEPhthI859gU+UYpfszmBehWZLF4Zgk3URGs8CHRZ21VXZAcKUKcTqNTNvPE4K
	Cw3z4c6iGaaTqj7WHkOYXy3IThhWFmJfVSdFHm6dlLMxve1eiDKyUVq04Et3D1WNCfMmpycrLbt
	gW58p8Ne/KuMojCpUmyl0T+poITcyvaRUd0JJ/sRi97slOupYlhFXOOabnMt80dZVRWhtsv7HB/
	CTaK3wKo6MESzKhdDvjnF3eer4NfFhuxFtNMWYX7Xqh1mclOwCyViZQgTxhbm/eszs/iJWUQZmH
	hfg1PhzD8ysb2FlzWA7S8YtIGDUij6p6uyMM16n5jAPR2yATJOsuvQJ8MuC5k4DUJcNFSz/z8Rp
	/sDWq7eTnJ+yQz45mrBsUfXGYU7e6uyeT1snDK1k5TgphJqGrfDu4OdbMQItRhIkdbq8MEsAa+O
	72HeHy7S+yrSvqz7CBvY84=
X-Received: by 2002:a05:690c:b99:b0:8b4:e258:454 with SMTP id 00721157ae682-8b520436ec5mr91808717b3.38.1795890470399;
        Sat, 28 Nov 2026 10:27:50 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028d628sm106305077b3.8.2026.11.28.10.27.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:48 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:47 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Breno Leitao <leitao@debian.org>, Alexander Graf <graf@amazon.com>,
	Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 1/9] kho: Reclaim the metadata page left reserved after
	kexec
In-Reply-To: <DMZ9V6MU9XNZ.3J23SCKTSDHB@soleen.com>
References: <cover.1794383544.git.chris@chrisdown.name>
	<63ca64c004b296a998a3e531f8c0c4964916b70c.1794383544.git.chris@chrisdown.name>
	<DMZ9V6MU9XNZ.3J23SCKTSDHB@soleen.com>
Message-ID: <awsdI3VTudcIbihH@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_102751_665786_F051DFC6 
X-CRM114-Status: UNSURE (   4.02  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

Pasha Tatashin writes:
>This re-ordering can be removed, now that we applied:
>https://lore.kernel.org/all/179508700586.361583.12491114908870226409.b4-ty@b4/

Oh thanks! That's great, I've removed the re-ordering then.

Best,

Chris

